"""API v1 router aggregating all feature routers."""

from fastapi import APIRouter

from app.api.v1.endpoints import auth, erp, health, student

api_router = APIRouter()
api_router.include_router(health.router)
api_router.include_router(auth.router)
api_router.include_router(student.router)
api_router.include_router(erp.router)
