FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

RUN groupadd --system pao && useradd --system --gid pao --create-home pao

COPY pyproject.toml README.md ./
COPY src ./src

RUN python -m pip install --upgrade pip \
    && python -m pip install .

USER pao

EXPOSE 8000

CMD ["uvicorn", "pao.main:app", "--host", "0.0.0.0", "--port", "8000"]
