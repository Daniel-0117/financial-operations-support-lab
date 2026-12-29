from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def root():
    return{"name": "FOSL API", "version": "0.1", "docs": "/docs", "health": "/health"}


@app.get("/health")
def health():
    return{"status": "ok"}