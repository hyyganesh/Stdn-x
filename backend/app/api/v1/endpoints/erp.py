"""Shared Campus ERP endpoints for Chairman, Principal, Admin, and Faculty."""

from typing import List
from fastapi import APIRouter, Depends, HTTPException, status
from pydantic import BaseModel, EmailStr
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.api.deps import require_roles
from app.core.security import hash_password
from app.database.session import get_db
from app.models.user import User
from app.schemas.auth import UserResponse

router = APIRouter(prefix="/erp", tags=["Campus ERP"])

ERP_ROLES = ("chairman", "principal", "admin", "faculty")
EXEC_ROLES = ("chairman", "principal", "admin")


class ErpUserCreate(BaseModel):
    email: EmailStr
    college_id: str
    full_name: str
    role: str
    password: str = "Campus@123"


@router.get("/overview")
def get_erp_overview(
    current_user: User = Depends(require_roles(*ERP_ROLES)),
    db: Session = Depends(get_db),
) -> dict:
    """Return college-wide ERP overview metrics."""
    users = db.scalars(select(User)).all()
    return {
        "is_demo_data": True,
        "actor_role": current_user.role,
        "metrics": {
            "total_accounts": len(users),
            "students_count": sum(1 for u in users if u.role == "student"),
            "faculty_count": sum(1 for u in users if u.role == "faculty"),
            "pending_approvals": sum(1 for u in users if not u.is_approved),
            "departments_count": 5,
            "fee_collection_rate": 91.4,
            "average_attendance": 84.2,
        },
    }


@router.get("/users", response_model=List[UserResponse])
def list_erp_users(
    role: str | None = None,
    current_user: User = Depends(require_roles(*ERP_ROLES)),
    db: Session = Depends(get_db),
) -> List[User]:
    """List student/faculty/staff accounts for ERP directory & management."""
    stmt = select(User)
    if role:
        stmt = stmt.where(User.role == role)
    return list(db.scalars(stmt).all())


@router.post("/users", response_model=UserResponse, status_code=status.HTTP_201_CREATED)
def create_erp_user(
    payload: ErpUserCreate,
    current_user: User = Depends(require_roles(*EXEC_ROLES)),
    db: Session = Depends(get_db),
) -> User:
    """Create an approved student, faculty, or staff account from Campus ERP."""
    existing = db.scalar(select(User).where(User.email == payload.email.lower()))
    if existing:
        raise HTTPException(status_code=409, detail="Email already registered.")
    user = User(
        email=payload.email.lower(),
        college_id=payload.college_id.strip(),
        full_name=payload.full_name.strip(),
        role=payload.role,
        password_hash=hash_password(payload.password),
        is_active=True,
        is_approved=True,
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return user


@router.patch("/users/{user_id}/approve", response_model=UserResponse)
def approve_user(
    user_id: str,
    current_user: User = Depends(require_roles(*EXEC_ROLES)),
    db: Session = Depends(get_db),
) -> User:
    """Approve a pending student or faculty account."""
    user = db.get(User, user_id)
    if not user:
        raise HTTPException(status_code=404, detail="User not found.")
    user.is_approved = True
    db.commit()
    db.refresh(user)
    return user
