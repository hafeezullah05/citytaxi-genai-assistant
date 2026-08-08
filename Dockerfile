FROM python:3.11-slim

WORKDIR /app

COPY pyproject.toml ./
COPY api ./api
COPY ingestion ./ingestion
COPY retrieval ./retrieval
COPY tools ./tools
COPY agents ./agents
COPY evals ./evals

RUN pip install --no-cache-dir .

EXPOSE 8000

CMD ["uvicorn", "api.main:app", "--host", "0.0.0.0", "--port", "8000"]
