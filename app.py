import os
import socket
from flask import Flask, jsonify

app = Flask(__name__)

@app.get("/")
def home():
    training_day = os.getenv("TRAINING_DAY", "not-set")
    return f"Hello from {socket.gethostname()} - Day {training_day}"

@app.get("/health")
def health():
    return jsonify(status="ok"), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
