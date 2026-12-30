"""Application settings loaded from environment variables."""

from functools import lru_cache
from typing import List
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Central settings for SDTn-X backend."""

    APP_NAME: str = "SDTn-X Smart Digital Campus API"
    APP_VERSION: str = "0.1.0"
    ENVIRONMENT: str = "development"
    DEBUG: bool = True

    SECRET_KEY: str = "dev-only-secret-key-change-in-production"
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 60
    ALLOWED_COLLEGE_DOMAIN: str = "sdtnx.edu"
    ADDITIONAL_ALLOWED_DOMAINS: List[str] = ["sdtnx.com", "sdtnx.edu"]
    RATE_LIMIT_REQUESTS_PER_MINUTE: int = 120

    DATABASE_URL: str = (
        "postgresql+psycopg://sdtnx_user:sdtnx_dev_password@localhost:5432/sdtnx_db"
    )
    CORS_ORIGINS: List[str] = [
        "http://localhost:3000",
        "http://localhost:8080",
        "http://127.0.0.1:8080",
    ]

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        case_sensitive=True,
        extra="ignore",
    )


@lru_cache
def get_settings() -> Settings:
    """Return cached settings instance."""
    return Settings()
