from fastapi import FastAPI

app = FastAPI(title="City Taxi GenAI Assistant")


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


@app.get("/")
def hello() -> dict[str, str]:
    return {"message": "hello world"}
