
import os
from flask import Flask, jsonify

app = Flask(__name__)

employees = [
    {"id": 1, "name": "John", "department": "IT"},
    {"id": 2, "name": "David", "department": "Finance"},
    {"id": 3, "name": "Alex", "department": "HR"}
]


@app.route("/")
def home():
    return jsonify({
        "application": "Employee Management API",
        "status": "Running"
    })


@app.route("/api/employees")
def get_employees():
    return jsonify(employees)


@app.route("/health")
def health():
    return jsonify({"status": "UP"})


@app.route("/version")
def version():
    return jsonify({"version": "1.0.0"})


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 8080))
    app.run(host="127.0.0.1", port=port)
