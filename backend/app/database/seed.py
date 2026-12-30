"""Development demo account seeding for SDTn-X."""

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.security import hash_password
from app.models.user import User

DEMO_ACCOUNTS = [
    {
        "email": "student.demo@sdtnx.com",
        "college_id": "24SDT1001",
        "full_name": "Demo Student (CSE)",
        "role": "student",
        "password": "Student@123",
    },
    {
        "email": "faculty.demo@sdtnx.com",
        "college_id": "FAC2001",
        "full_name": "Dr. Demo Faculty",
        "role": "faculty",
        "password": "Faculty@123",
    },
    {
        "email": "admin.demo@sdtnx.com",
        "college_id": "ADM1001",
        "full_name": "Demo System Admin",
        "role": "admin",
        "password": "Admin@123",
    },
    {
        "email": "principal.demo@sdtnx.com",
        "college_id": "PRI0001",
        "full_name": "Dr. Demo Principal",
        "role": "principal",
        "password": "Principal@123",
    },
    {
        "email": "chairman.demo@sdtnx.com",
        "college_id": "CHR0001",
        "full_name": "Demo Chairman",
        "role": "chairman",
        "password": "Chairman@123",
    },
]


def seed_demo_users(db: Session) -> int:
    """Create clearly labelled development demo accounts if they do not exist."""
    created = 0
    for acc in DEMO_ACCOUNTS:
        existing = db.scalar(select(User).where(User.email == acc["email"]))
        if existing:
            continue
        user = User(
            email=acc["email"],
            college_id=acc["college_id"],
            full_name=acc["full_name"],
            role=acc["role"],
            password_hash=hash_password(acc["password"]),
            is_active=True,
            is_approved=True,
        )
        db.add(user)
        created += 1
    if created:
        db.commit()
    return created
