# Use Python 3.10 slim image
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy all application files
COPY . .

# Verify structure
RUN echo "📁 Project structure in Docker:" && \
    ls -la && \
    echo "📁 Backend:" && ls -la backend/ && \
    echo "📁 Frontend:" && ls -la frontend/ && \
    echo "📁 Models:" && ls -la models/ && \
    echo "📁 Model files:" && ls -la models/khmer_summarization_model/

# Expose port
EXPOSE 5000

# Set environment variables
ENV PYTHONUNBUFFERED=1

# Run the application
CMD ["python", "backend/app.py"]