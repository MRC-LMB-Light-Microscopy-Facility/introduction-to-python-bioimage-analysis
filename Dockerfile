# syntax=docker/dockerfile:1

# ==========================================
# Stage 1: Builder (compilers, git, uv)
# ==========================================
FROM python:3.12-slim AS builder

# Upgrade existing OS packages and install build tools only in this stage
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PROJECT_ENVIRONMENT=/opt/venv

WORKDIR /app

COPY pyproject.toml uv.lock* ./
RUN uv sync --extra cu126 --frozen --no-install-project --no-dev

# ==========================================
# Stage 2: Runtime (minimal OS + graphics libs only)
# ==========================================
FROM python:3.12-slim AS runtime

# Patch base OS packages and install ONLY runtime shared libraries (no compilers, curl, or git)
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    libgl1 \
    libglib2.0-0 \
    libgomp1 \
    libxext6 \
    libxrender1 \
    libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user for Jupyter
RUN useradd --create-home --shell /bin/bash appuser

COPY --from=builder /opt/venv /opt/venv

ENV VIRTUAL_ENV=/opt/venv \
    PATH="/opt/venv/bin:$PATH" \
    PYTHONUNBUFFERED=1

WORKDIR /app
RUN chown appuser:appuser /app

USER appuser

EXPOSE 8888

# Updated ServerApp flag for modern JupyterLab (NotebookApp.token is deprecated)
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--ServerApp.token=''"]
