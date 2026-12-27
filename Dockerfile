
# Start with Python 3.9 lightweight image
FROM python:3.9-slim

# Set working directory inside the container
WORKDIR /app

# Copy requirements into the container
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the service package
COPY service ./service

# Create a non-root user and give ownership of app folder
RUN useradd -m theia && chown -R theia /app

# Switch to the non-root user
USER theia

# Expose application port
EXPOSE 8080

# Start the Flask application using Gunicorn
CMD ["gunicorn", "--bind=0.0.0.0:8080", "--log-level=info", "service:app"]
