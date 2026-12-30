"""Smoke tests for SDTn-X FastAPI application."""

from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_root_endpoint() -> None:
    response = client.get("/")
    assert response.status_code == 200
    body = response.json()
    assert body["name"] == "SDTn-X Smart Digital Campus API"
    assert body["health"] == "/api/v1/health"


def test_health_endpoint_structure() -> None:
    response = client.get("/api/v1/health")
    assert response.status_code == 200
    body = response.json()
    assert body["status"] in {"ok", "degraded"}
    assert body["database"] in {"connected", "unreachable"}
    assert "version" in body
