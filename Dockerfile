FROM python:3.11-slim

WORKDIR /app

# Copy and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY . .

# Cloud Run forwards traffic to port 8080 by default
EXPOSE 8080

# Run Flask application using Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app.app:app", "--workers", "2", "--timeout", "120"]
