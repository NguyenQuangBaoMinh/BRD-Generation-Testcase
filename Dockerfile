# Base image Python
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Copy requirements trước để tận dụng cache
COPY requirements.txt .

# Cài đặt các thư viện hệ thống cần thiết
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    libldap2-dev \
    libsasl2-dev \
    libssl-dev \
    libffi-dev \
    libxml2-dev \
    libxslt1-dev \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Cài đặt dependencies Python
RUN pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ source code
COPY . .

# Expose port Flask
EXPOSE 5001

# Environment variables (sẽ override bằng docker-compose)
ENV FLASK_APP=run.py
ENV FLASK_ENV=production

# Run app
CMD ["python", "run.py"]
