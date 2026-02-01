# Base stage with uv
FROM python:3.11-slim AS base
WORKDIR /app

# Install uv
RUN pip install --no-cache-dir uv

# Copy dependency files
COPY pyproject.toml ./
COPY services/api/pyproject.toml ./services/api/

# Install dependencies using uv
RUN uv pip install --system -e ./services/api

# Production stage
FROM python:3.11-slim
WORKDIR /app

# Copy installed packages from base stage
COPY --from=base /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=base /usr/local/bin /usr/local/bin

# Copy application code
COPY services/api/ ./services/api/

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV PATH="/app/services/api:${PATH}"

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')"

# Run the application
CMD ["python", "-m", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
