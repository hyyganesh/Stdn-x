"""FastAPI application entrypoint for SDTn-X."""

from contextlib import asynccontextmanager
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.v1.router import api_router
from app.core.config import get_settings
from app.database.base import Base
from app.database.seed import seed_demo_users
from app.database.session import SessionLocal, engine
from app.middleware.rate_limit import RateLimitMiddleware


@asynccontextmanager
async def lifespan(_: FastAPI):
    """Ensure tables & dev demo accounts exist when DB is reachable in development."""
    settings = get_settings()
    if settings.ENVIRONMENT == "development":
        try:
            Base.metadata.create_all(bind=engine)
            with SessionLocal() as db:
                seed_demo_users(db)
        except Exception:
            pass
    yield


def create_application() -> FastAPI:
    """Construct and configure the FastAPI application."""
    settings = get_settings()

    application = FastAPI(
        title=settings.APP_NAME,
        version=settings.APP_VERSION,
        docs_url="/docs",
        redoc_url="/redoc",
        openapi_url="/openapi.json",
        lifespan=lifespan,
    )

    application.add_middleware(
        RateLimitMiddleware,
        max_requests_per_minute=settings.RATE_LIMIT_REQUESTS_PER_MINUTE,
    )
    application.add_middleware(
        CORSMiddleware,
        allow_origins=settings.CORS_ORIGINS,
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    application.include_router(api_router, prefix="/api/v1")

    @application.get("/", tags=["Root"])
    def root() -> dict:
        return {
            "name": settings.APP_NAME,
            "version": settings.APP_VERSION,
            "docs": "/docs",
            "health": "/api/v1/health",
        }

    return application


app = create_application()
