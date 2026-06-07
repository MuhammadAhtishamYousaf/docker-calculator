FROM python:3.12-slim

WORKDIR /app

COPY . .

RUN pip install UV

RUN uv sync

EXPOSE 8000

CMD ["uv", "run", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]