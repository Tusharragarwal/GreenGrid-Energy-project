# Python base image
FROM python:3.11-slim

# Working directory inside container
WORKDIR /app

# Python configuration
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Copy dependency file
COPY backend/requirements.txt /app/backend/requirements.txt

# Install dependencies
RUN pip install --no-cache-dir \
    -r /app/backend/requirements.txt \
    && pip install --no-cache-dir "gunicorn>=22,<24"

# Copy backend application
COPY backend/ /app/backend/

# Copy frontend website
COPY website/ /app/website/

# Create non-root user
RUN useradd --create-home appuser \
    && chown -R appuser:appuser /app

USER appuser

# Application port
EXPOSE 5000

# Start Flask application using Gunicorn
CMD ["gunicorn", "--chdir", "/app/backend", "--bind", "0.0.0.0:5000", "--workers", "2", "app:app"]