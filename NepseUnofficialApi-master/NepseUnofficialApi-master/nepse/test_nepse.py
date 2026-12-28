from flask import Flask, jsonify
from nepse import Nepse

app = Flask(__name__)
nepse = Nepse()
nepse.setTLSVerification(False)

@app.route("/companies")
def companies():
    return jsonify(nepse.getCompanyList())

app.run(debug=True)