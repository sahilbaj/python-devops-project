
from app.main import app

client = app.test_client()


def test_home():
    response = client.get("/")

    assert response.status_code == 200
    assert response.json["status"] == "Running"


def test_employees():
    response = client.get("/api/employees")

    assert response.status_code == 200
    assert len(response.json) == 3


def test_health():
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json["status"] == "UP"


def test_version():
    response = client.get("/version")

    assert response.status_code == 200
    assert response.json["version"] == "1.0.0"
