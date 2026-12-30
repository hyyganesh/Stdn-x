"""Authentication and registration business logic."""

from datetime import datetime, timezone
from fastapi import HTTPException, status
from sqlalchemy import or_, select
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.core.security import create_access_token, hash_password, verify_password
from app.models.user import User
from app.schemas.auth import LoginRequest, RegisterRequest, TokenResponse, UserResponse


def register_college_user(db: Session, payload: RegisterRequest) -> User:
    """Register a college-domain user pending admin approval."""
    settings = get_settings()
    email_lower = payload.email.lower().strip()
    allowed_domains = {
        d.lower().lstrip("@")
        for d in [settings.ALLOWED_COLLEGE_DOMAIN, *settings.ADDITIONAL_ALLOWED_DOMAINS]
    }
    domain = email_lower.split("@")[-1] if "@" in email_lower else ""
    if domain not in allowed_domains:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail=f"Registration restricted to {', '.join(sorted(allowed_domains))} accounts.",
        )

    existing = db.scalar(
        select(User).where(
            or_(User.email == email_lower, User.college_id == payload.college_id.strip())
        )
    )
    if existing:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="An account with this email or college ID already exists.",
        )

    user = User(
        email=email_lower,
        college_id=payload.college_id.strip(),
        full_name=payload.full_name.strip(),
        password_hash=hash_password(payload.password),
        role=payload.role,
        phone=payload.phone,
        is_active=True,
        is_approved=False,
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return user


def authenticate_user(db: Session, payload: LoginRequest) -> TokenResponse:
    """Authenticate an approved, active user by email or college ID."""
    ident = payload.identifier.strip().lower()
    user = db.scalar(
        select(User).where(
            or_(User.email == ident, User.college_id.ilike(payload.identifier.strip()))
        )
    )
    if not user or not verify_password(payload.password, user.password_hash):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid college credentials.",
        )

    if payload.role and user.role != payload.role:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Selected role does not match account permissions.",
        )

    if not user.is_active:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Account is deactivated. Contact college administration.",
        )

    if not user.is_approved:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Account is pending administrator approval.",
        )

    user.last_login_at = datetime.now(timezone.utc)
    db.commit()
    db.refresh(user)

    token = create_access_token(subject=user.id, role=user.role)
    return TokenResponse(
        access_token=token,
        user=UserResponse.model_validate(user),
    )
