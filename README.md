# City Taxi GenAI Assistant

RAG + LLM + Multi-Agent customer support/booking assistant for City Taxi Saarbrücken.

## Stack
Python / FastAPI / OpenAI / Qdrant / sentence-transformers / LangChain (Phase 3) / Docker

## Local development

```bash
python3.12 -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"
pre-commit install
uvicorn api.main:app --reload
```

## Docker (requires Docker Desktop)

```bash
docker compose up
```

Then visit http://localhost:8000/health

## Tests

```bash
pytest
```

## Project layout

- `data/` — structured knowledge base (services, tariffs, policies) in EN/DE/FR
- `ingestion/` — chunking + embedding pipeline into Qdrant
- `retrieval/` — vector search + metadata filtering
- `tools/` — deterministic tools (fare calculator, booking extraction) — never LLM-guessed
- `agents/` — router + specialized agents (Phase 3)
- `api/` — FastAPI app
- `evals/` — retrieval/faithfulness/guardrail eval harnesses, CI-gated
- `frontend/` — chat widget
- `infra/` — deployment config
- `tests/` — unit tests

## Roadmap

See [taxi-genai-assistant-12-week-plan.md](taxi-genai-assistant-12-week-plan.md) for the full 12-week engineering plan.

_Last verified: staging deploy pipeline wired up._
