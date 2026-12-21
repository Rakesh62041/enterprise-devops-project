from app.app import app


def test_health_endpoint_returns_healthy():
    response = app.test_client().get("/health")
    assert response.status_code == 200
    assert response.get_json() == {"status": "healthy"}


def test_home_endpoint_returns_application_status():
    response = app.test_client().get("/")
    assert response.status_code == 200
    payload = response.get_json()
    assert payload["application"] == "Enterprise DevOps Project"
    assert payload["status"] == "running"
