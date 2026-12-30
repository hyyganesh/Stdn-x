"""Shared Student App endpoints (protected by RBAC)."""

from fastapi import APIRouter, Depends

from app.api.deps import require_roles
from app.models.user import User

router = APIRouter(prefix="/student", tags=["Student App"])


@router.get("/dashboard")
def get_student_dashboard(
    current_user: User = Depends(require_roles("student", "admin", "principal", "chairman")),
) -> dict:
    """Return clearly labelled demo student dashboard summary."""
    return {
        "is_demo_data": True,
        "student": {
            "id": current_user.id,
            "college_id": current_user.college_id,
            "full_name": current_user.full_name,
            "email": current_user.email,
            "department": "Computer Science & Engineering",
            "semester": "Semester IV",
            "cgpa": 8.74,
            "attendance_percentage": 86.0,
        },
        "upcoming_classes": [
            {"subject": "Operating Systems", "time": "09:30 AM", "room": "CS-204"},
            {"subject": "Database Management Systems", "time": "11:00 AM", "room": "CS-201"},
        ],
        "upcoming_exams": [
            {"subject": "DBMS Mid-Term (Demo)", "date": "2027-01-14", "type": "Mid-1"},
        ],
    }
