FROM python:3.11-slim
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

WORKDIR /App

RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq-dev \
    gcc \   
    && rm -rf /var/lib/apt/lists/*

    COPY requirements.txt /App/
    RUN pip install --no-cache-dir -r requirements.txt

    COPY . /App/

    EXPOSE 8000

    CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]