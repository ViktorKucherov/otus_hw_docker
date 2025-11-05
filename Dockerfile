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
