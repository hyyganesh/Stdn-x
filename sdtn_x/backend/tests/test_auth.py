"""Unit tests for college-only registration, approval gating, and JWT login."""

from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from app.core.security import hash_password
from app.database.base import Base
from app.database.session import get_db
from app.main import app
from app.models.user import User

SQLALCHEMY_TEST_URL = "sqlite://"
engine = create_engine(
    SQLALCHEMY_TEST_URL,
    connect_args={"check_same_thread": False},
    poolclass=StaticPool,
)
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


app.dependency_overrides[get_db] = override_get_db
Base.metadata.create_all(bind=engine)
client = TestClient(app)


def test_reject_non_college_domain_registration() -> None:
    res = client.post(
        "/api/v1/auth/register",
        json={
            "email": "outsider@gmail.com",
            "college_id": "EXT001",
            "full_name": "External User",
            "password": "StrongPassword123",
            "role": "student",
        },
    )
    assert res.status_code == 403


def test_register_pending_approval_and_login_flow() -> None:
    res = client.post(
        "/api/v1/auth/register",
        json={
            "email": "demo.student@sdtnx.edu",
            "college_id": "24SDT1001",
            "full_name": "Demo Student",
            "password": "StrongPassword123",
            "role": "student",
        },
    )
    assert res.status_code == 201
    assert res.json()["is_approved"] is False

    # Unapproved account cannot log in yet
    blocked = client.post(
        "/api/v1/auth/login",
        json={"identifier": "24SDT1001", "password": "StrongPassword123", "role": "student"},
    )
    assert blocked.status_code == 403

    # Approve account directly in test DB and verify login + /me
    with TestingSessionLocal() as db:
        user = db.query(User).filter(User.college_id == "24SDT1001").first()
        user.is_approved = True
        db.commit()

    login_res = client.post(
        "/api/v1/auth/login",
        json={"identifier": "24SDT1001", "password": "StrongPassword123", "role": "student"},
    )
    assert login_res.status_code == 200
    token = login_res.json()["access_token"]

    me_res = client.get("/api/v1/auth/me", headers={"Authorization": f"Bearer {token}"})
    assert me_res.status_code == 200
    assert me_res.json()["college_id"] == "24SDT1001"
