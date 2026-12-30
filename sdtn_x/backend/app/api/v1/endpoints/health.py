"""Health check endpoints for SDTn-X API."""

from fastapi import APIRouter

from app.core.config import get_settings
from app.database.session import check_database_connection

router = APIRouter(tags=["Health"])


@router.get("/health")
def health_check() -> dict:
    """Return API and database connectivity status."""
    settings = get_settings()
    db_ok = check_database_connection()
    return {
        "status": "ok" if db_ok else "degraded",
        "service": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "environment": settings.ENVIRONMENT,
        "database": "connected" if db_ok else "unreachable",
    }
