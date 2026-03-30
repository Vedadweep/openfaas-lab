FROM python:3.11-slim-buster

RUN pip install flask

WORKDIR /home/app

COPY index.py .

EXPOSE 8080

ENV Http_Port=8080

CMD ["python", "index.py"]