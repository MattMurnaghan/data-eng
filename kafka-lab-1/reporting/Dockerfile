FROM python:3.14-slim
WORKDIR /usr/local/app
COPY requirements.txt /usr/local/app/
RUN python -m pip install -r requirements.txt
COPY report.py /usr/local/app/
CMD ["python", "-u", "report.py"]
