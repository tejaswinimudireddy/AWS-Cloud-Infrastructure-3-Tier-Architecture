# Use Python base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend application files
COPY . .

# Expose backend port
EXPOSE 5000

# Start Python backend
CMD ["python", "app.py"]
