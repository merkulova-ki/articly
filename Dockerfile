FROM python:3.12

WORKDIR /app

COPY . .

RUN rm -rf .venv

RUN pip install --upgrade pip

RUN mkdir -p static

RUN pip install -r requirements.txt

CMD alembic upgrade head && uvicorn main:app --host 0.0.0.0 --port 8013 --reload
