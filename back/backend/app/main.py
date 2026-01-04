import os
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles

app = FastAPI(title="Fullstack App")

# Load environment
ENV = os.getenv("ENV", "dev")  # "dev" or "prod"
FRONTEND_PORT = int(os.getenv("FRONTEND_PORT", 5173))

# CORS for local development
if ENV == "dev":
    app.add_middleware(
        CORSMiddleware,
        allow_origins=[f"http://localhost:{FRONTEND_PORT}", "http://127.0.0.1:8000"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

# Mount frontend in prod
if ENV == "prod":
    frontend_path = os.path.join(os.path.dirname(__file__), "frontend_dist")
    if os.path.exists(frontend_path):
        app.mount("/", StaticFiles(directory=frontend_path, html=True), name="frontend")
    else:
        print(f"Warning: frontend_dist not found at {frontend_path}")

# API routes under /api
@app.get("/api/hello")
def api_hello():
    return {"message": "Hello FastAPI"}

@app.get("/api/ping")
def api_ping():
    return {"status": "ok"}
