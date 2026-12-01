FROM python:3.12-slim

WORKDIR /app


COPY requirements.txt .

RUN pip install -r requirements.txt

COPY . .

EXPOSE 8000
CMD ["sh", "-c", "for i in 1 2 3 4 5 6 7 8 9 10; do if alembic upgrade head; then break; fi; if [ \"$i\" = \"10\" ]; then exit 1; fi; sleep 3; done; exec uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}"]
