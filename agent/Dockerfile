
FROM python:3.11-slim

# Install uv for fast package management
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

# Set working directory
WORKDIR /app

# Copy dependency files
COPY pyproject.toml ./

# Install dependencies using uv
# We don't have a lock file yet, so we just install from pyproject.toml
RUN uv pip install --system .

# Copy application code
COPY . .

# Command to run the agent (placeholder, will need specific entrypoint)
# For now, just keep the container alive or run a placeholder script
CMD ["python", "-c", "import time; print('Agent service started'); time.sleep(3600)"]
