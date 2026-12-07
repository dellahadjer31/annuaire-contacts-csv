
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

RUN mkdir -p /app/data

COPY contacts.csv /app/data/contacts.csv

ENV CSV_FILE=/app/data/contacts.csv

EXPOSE 5000

CMD ["python", "app.py"]

