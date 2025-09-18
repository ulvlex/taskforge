FROM python:3.12.8-slim-bookworm

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

# Установка poetry
RUN pip install --no-cache-dir poetry==2.0.0

# Копируем зависимости
COPY pyproject.toml poetry.lock* ./
RUN poetry install --no-root --no-cache

# Копируем код
COPY ./src .

CMD ["uvicorn", "project.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]