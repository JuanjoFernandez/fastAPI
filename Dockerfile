FROM python:3.11.15-slim-trixie

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PYTHONPATH=/app/project1:/app

RUN pip install --no-cache-dir fastapi uvicorn debugpy

COPY . ./

EXPOSE 8000 5678

CMD ["python", "-m", "debugpy", "--listen", "0.0.0.0:5678", "-m", "uvicorn", "books:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]

