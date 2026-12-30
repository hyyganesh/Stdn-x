"""Pydantic schemas for authentication and user profiles."""

from typing import Literal, Optional
from pydantic import BaseModel, EmailStr, Field


RoleType = Literal["student", "faculty", "admin", "principal", "chairman"]


class RegisterRequest(BaseModel):
    email: EmailStr
    college_id: str = Field(min_length=3, max_length=64)
    full_name: str = Field(min_length=2, max_length=150)
    password: str = Field(min_length=8, max_length=128)
    role: Literal["student", "faculty"] = "student"
    phone: Optional[str] = Field(default=None, max_length=30)


class LoginRequest(BaseModel):
    identifier: str = Field(
        min_length=3,
        max_length=255,
        description="College email or student/faculty ID",
    )
    password: str = Field(min_length=6, max_length=128)
    role: Optional[RoleType] = None


class UserResponse(BaseModel):
    id: str
    email: str
    college_id: str
    full_name: str
    role: RoleType
    phone: Optional[str] = None
    is_active: bool
    is_approved: bool

    model_config = {"from_attributes": True}


class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    user: UserResponse
