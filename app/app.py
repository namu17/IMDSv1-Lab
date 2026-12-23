from flask import Flask, request
import requests
import os

port = int(os.environ.get("APP_PORT", "80"))

app = Flask(__name__)

@app.route("/")
def index():
    return "/req?url={URL}"

@app.route("/req")
def req_url():
    url = request.args.get("url")
    response = requests.get(url)
    return response.text

app.run(host="0.0.0.0", port=port)