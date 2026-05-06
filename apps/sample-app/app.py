from flask import Flask
import time

app = Flask(__name__)

start = time.time()
count = 0

@app.route("/")
def home():
    global count
    count += 1
    return "Mini IDP Running"

@app.route("/health")
def health():
    return {"status":"UP"}

@app.route("/metrics")
def metrics():
    uptime = int(time.time() - start)

    return f"""
# HELP requests_total Total requests
# TYPE requests_total counter
requests_total {count}

# HELP uptime_seconds Uptime
# TYPE uptime_seconds gauge
uptime_seconds {uptime}
"""

app.run(host="0.0.0.0", port=5000)