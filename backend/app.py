from flask import Flask, jsonify, send_from_directory
from pathlib import Path
import logging
import os

app = Flask(__name__)

BASE_DIR = Path(__file__).resolve().parent
WEBSITE_DIR = BASE_DIR.parent / "website"

APP_VERSION = "v1.0.0"

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

solar_plants = [
    {
        "id": 1,
        "name": "Coimbatore Solar Park",
        "location": "Coimbatore, Tamil Nadu",
        "generation": 480,
        "target": 500,
        "status": "Operational"
    },
    {
        "id": 2,
        "name": "Madurai Solar Park",
        "location": "Madurai, Tamil Nadu",
        "generation": 210,
        "target": 350,
        "status": "Warning"
    },
    {
        "id": 3,
        "name": "Tirunelveli Solar Park",
        "location": "Tirunelveli, Tamil Nadu",
        "generation": 0,
        "target": 400,
        "status": "Offline"
    }
]


@app.route("/")
def home():
    return send_from_directory(WEBSITE_DIR, "index.html")


@app.route("/style.css")
def styles():
    return send_from_directory(WEBSITE_DIR, "style.css")


@app.route("/script.js")
def javascript():
    return send_from_directory(WEBSITE_DIR, "script.js")


@app.route("/api/facilities")
def get_facilities():
    app.logger.info("Solar facility data requested")
    return jsonify(solar_plants)


@app.route("/api/summary")
def get_summary():
    total_generation = sum(
        plant["generation"] for plant in solar_plants
    )

    total_target = sum(
        plant["target"] for plant in solar_plants
    )

    return jsonify({
        "total_facilities": len(solar_plants),
        "total_generation": total_generation,
        "total_target": total_target,
        "offline_facilities": sum(
            plant["status"] == "Offline"
            for plant in solar_plants
        ),
        "operational_facilities": sum(
            plant["status"] == "Operational"
            for plant in solar_plants
        )
    })


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "version": APP_VERSION
    }), 200


@app.route("/api/version")
def version():
    return jsonify({
        "version": APP_VERSION
    })


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))

    app.run(
        host="127.0.0.1",
        port=port,
        debug=False
    )