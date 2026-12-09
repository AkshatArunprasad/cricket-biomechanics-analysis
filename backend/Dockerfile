# Container for the FastAPI backend (works on Hugging Face Spaces, Render, etc.)
FROM python:3.11-slim

# System libraries OpenCV needs to read video files.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libgl1 libglib2.0-0 ffmpeg \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY main.py pose_landmarker_lite.task ./

# Hosting platforms tell the app which port to use through $PORT
# (Hugging Face Spaces uses 7860).
ENV PORT=7860
EXPOSE 7860

CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT}"]
