# Dockerfile для веб-приложения на FastAPI
# 
# Как запустить контейнер:
# docker build -t fastapi-app .
# docker run -p 8000:8000 fastapi-app
#
# Или одной командой:
# docker run -p 8000:8000 $(docker build -q .)
#
# После запуска приложение будет доступно по адресу: http://localhost:8000
# Эндпоинт для проверки: http://localhost:8000/ping/

FROM python:3.12-bookworm

# Установка рабочей директории
WORKDIR /app

# Копирование файла зависимостей
COPY requirements.txt .

# Установка зависимостей
RUN pip install --no-cache-dir -r requirements.txt

# Копирование всех модулей приложения
COPY app/ ./app/

# Объявление используемого порта
EXPOSE 8000

# Запуск веб-сервера uvicorn
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
