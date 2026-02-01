"""FastAPI application entry point."""
from datetime import datetime
from typing import asdict

from fastapi import FastAPI
from fastapi.responses import JSONResponse
from pydantic import BaseModel

app = FastAPI(
    title="Microservice API",
    description="Backend API service",
    version="0.1.0",
)


class HelloResponse(BaseModel):
    """Response model for hello endpoint."""

    message: str
    timestamp: str


@app.get("/")
async def root() -> dict[str, str]:
    """Root endpoint."""
    return {"service": "api", "status": "healthy"}


@app.get("/health")
async def health() -> dict[str, str]:
    """Health check endpoint."""
    return {"status": "healthy"}


@app.get("/api/hello", response_model=HelloResponse)
async def hello() -> JSONResponse:
    """Hello endpoint that returns a greeting with timestamp."""
    response = HelloResponse(
        message="Hello from the backend microservice!",
        timestamp=datetime.utcnow().isoformat(),
    )
    return JSONResponse(content=asdict(response))


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)
