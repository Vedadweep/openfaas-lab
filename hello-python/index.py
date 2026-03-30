from flask import Flask, request
app = Flask(__name__)

@app.route("/", methods=["GET", "POST"])
def main():
    return "Hello from OpenFaaS! Input: " + request.get_data(as_text=True)

@app.route("/_/health", methods=["GET"])
def health():
    return "OK", 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)