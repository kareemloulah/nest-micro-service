FROM python:alpine3.21

# Set workdir
WORKDIR /app

# Install system deps (if needed)
# wget is for healthchecks
RUN apk add --no-cache \
        wget

# Create non-root user for security
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Copy and install dependencies
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# Change permissions so non-root user can run the app
RUN chown -R appuser:appgroup /app

# Switch to unprivileged user
USER appuser

EXPOSE 5000

# Use python -m to avoid path issues
CMD ["python", "app.py"]
