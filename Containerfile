#====== stage 1 ============
FROM docker.io/library/python:3.12-slim

# Prevent Python from writing .pyc files & buffering stdout
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set the workspace (where all our files will live)
WORKDIR /FastAPIProject

# 1. COPY requirements first (so we can install them)
COPY requirements.txt .

# 2. Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 3. Copy the rest of the app (main.py, etc.)
COPY . .

# 4. Expose the running port
EXPOSE 8000

# 5. Start the app
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]