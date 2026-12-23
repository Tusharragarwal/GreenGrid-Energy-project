import sys
from pathlib import Path

import pytest


# Add backend folder to Python import path
BACKEND_DIR = Path(__file__).resolve().parents[1]

sys.path.insert(0, str(BACKEND_DIR))


from app import app


# ==========================================
# TEST CLIENT SETUP
# ==========================================

@pytest.fixture
def client():

    app.config["TESTING"] = True

    with app.test_client() as test_client:
        yield test_client


# ==========================================
# TEST 1: APPLICATION HEALTH
# ==========================================

def test_health_endpoint(client):

    response = client.get("/health")

    assert response.status_code == 200

    data = response.get_json()

    assert data["status"] == "healthy"

    assert data["version"] == "v1.0.0"


# ==========================================
# TEST 2: SOLAR FACILITY DATA
# ==========================================

def test_solar_facilities(client):

    response = client.get("/api/facilities")

    assert response.status_code == 200

    data = response.get_json()

    assert len(data) == 3

    assert data[0]["name"] == "Coimbatore Solar Park"

    assert data[0]["generation"] == 480

    assert data[1]["status"] == "Warning"

    assert data[2]["status"] == "Offline"


# ==========================================
# TEST 3: TOTAL GENERATION
# ==========================================

def test_total_generation(client):

    response = client.get("/api/summary")

    assert response.status_code == 200

    data = response.get_json()

    assert data["total_generation"] == 690

    assert data["total_target"] == 1250

    assert data["total_facilities"] == 3


# ==========================================
# TEST 4: OFFLINE FACILITY COUNT
# ==========================================

def test_offline_facilities(client):

    response = client.get("/api/summary")

    assert response.status_code == 200

    data = response.get_json()

    assert data["offline_facilities"] == 1

    assert data["operational_facilities"] == 1


# ==========================================
# TEST 5: WEBSITE AVAILABILITY
# ==========================================

def test_website_homepage(client):

    response = client.get("/")

    assert response.status_code == 200

    assert b"GreenGrid Energy" in response.data


# ==========================================
# TEST 6: APPLICATION VERSION
# ==========================================

def test_application_version(client):

    response = client.get("/api/version")

    assert response.status_code == 200

    data = response.get_json()

    assert data["version"] == "v1.0.0"

    