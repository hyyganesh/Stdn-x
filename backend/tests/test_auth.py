"""Unit tests for college-only registration, seeded demo accounts, and RBAC."""

from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from app.database.base import Base
from app.database.seed import seed_demo_users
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
with TestingSessionLocal() as db:
    seed_demo_users(db)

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


def test_seeded_demo_accounts_and_rbac() -> None:
    accounts = [
        ("student.demo@sdtnx.com", "Student@123", "student"),
        ("principal.demo@sdtnx.com", "Principal@123", "principal"),
        ("chairman.demo@sdtnx.com", "Chairman@123", "chairman"),
        ("faculty.demo@sdtnx.com", "Faculty@123", "faculty"),
        ("admin.demo@sdtnx.com", "Admin@123", "admin"),
    ]
    tokens = {}
    for email, pwd, role in accounts:
        res = client.post(
            "/api/v1/auth/login",
            json={"identifier": email, "password": pwd, "role": role},
        )
        assert res.status_code == 200, f"Demo login failed for {email}: {res.text}"
        tokens[role] = res.json()["access_token"]

    # Student can access student dashboard, but NOT ERP overview
    stu_dash = client.get(
        "/api/v1/student/dashboard",
        headers={"Authorization": f"Bearer {tokens['student']}"},
    )
    assert stu_dash.status_code == 200
    assert stu_dash.json()["is_demo_data"] is True

    stu_erp = client.get(
        "/api/v1/erp/overview",
        headers={"Authorization": f"Bearer {tokens['student']}"},
    )
    assert stu_erp.status_code == 403

    # Principal and Chairman can access ERP overview
    for exec_role in ("principal", "chairman"):
        erp_res = client.get(
            "/api/v1/erp/overview",
            headers={"Authorization": f"Bearer {tokens[exec_role]}"},
        )
        assert erp_res.status_code == 200
        assert erp_res.json()["actor_role"] == exec_role


def test_register_pending_approval_and_login_flow() -> None:
    res = client.post(
        "/api/v1/auth/register",
        json={
            "email": "new.student@sdtnx.edu",
            "college_id": "24SDT9999",
            "full_name": "New Student",
            "password": "StrongPassword123",
            "role": "student",
        },
    )
    assert res.status_code == 201
    assert res.json()["is_approved"] is False

    blocked = client.post(
        "/api/v1/auth/login",
        json={"identifier": "24SDT9999", "password": "StrongPassword123", "role": "student"},
    )
    assert blocked.status_code == 403

    with TestingSessionLocal() as db:
        user = db.query(User).filter(User.college_id == "24SDT9999").first()
        user.is_approved = True
        db.commit()

    login_res = client.post(
        "/api/v1/auth/login",
        json={"identifier": "24SDT9999", "password": "StrongPassword123", "role": "student"},
    )
    assert login_res.status_code == 200
    token = login_res.json()["access_token"]

    me_res = client.get("/api/v1/auth/me", headers={"Authorization": f"Bearer {token}"})
    assert me_res.status_code == 200
    assert me_res.json()["college_id"] == "24SDT9999"
