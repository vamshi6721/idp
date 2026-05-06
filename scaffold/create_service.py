import os

name = input("Enter service name: ")

base = f"../apps/{name}"

os.makedirs(base, exist_ok=True)

app = '''
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Service Running"

app.run(host="0.0.0.0", port=5000)
'''

docker = f'''
FROM python:3.11-slim

WORKDIR /app

COPY . .

RUN pip install flask

EXPOSE 5000

CMD ["python", "app.py"]
'''

req = '''
flask
'''

with open(f"{base}/app.py", "w") as f:
    f.write(app)

with open(f"{base}/Dockerfile", "w") as f:
    f.write(docker)

with open(f"{base}/requirements.txt", "w") as f:
    f.write(req)

print(f"Service {name} created successfully")
print(f"Location: apps/{name}")