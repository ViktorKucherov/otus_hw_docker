from fastapi import FastAPI

app = FastAPI()


@app.get("/ping/")
async def ping():
    """
    Эндпоинт для проверки работы приложения.
    Возвращает JSON объект {"message": "pong"} со статусом 200.
    """
    return {"message": "pong"}

