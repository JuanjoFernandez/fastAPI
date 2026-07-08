from fastapi import FastAPI

app = FastAPI(title="FastAPI Container App")


@app.get("/")
def read_root():
    return {"message": "FastAPI container is running"}
