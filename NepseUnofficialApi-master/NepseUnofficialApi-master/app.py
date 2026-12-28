from flask import Flask, jsonify, render_template
from nepse import Nepse

app = Flask(__name__)

nepse = Nepse()
nepse.setTLSVerification(False)


@app.route("/")
def home():
    return """
    <h1>NEPSE Dashboard Running ✅</h1>
    <p>Go to /gainers-losers</p>
    """


@app.route("/gainers-losers")
def gainers_losers():

    data = nepse.getFloorSheet()

    stocks = {}

    for item in data:
        symbol = item.get("stockSymbol") or item.get("symbol")
        price = item.get("closePrice") or item.get("price")

        if not symbol or not price:
            continue

        try:
            price = float(price)
        except:
            continue

        if symbol not in stocks:
            stocks[symbol] = []

        stocks[symbol].append(price)

    results = []

    for symbol, prices in stocks.items():
        if len(prices) < 2:
            continue

        open_price = prices[0]
        close_price = prices[-1]
        change = close_price - open_price
        percent = (change / open_price) * 100 if open_price else 0

        results.append({
            "symbol": symbol,
            "change%": percent
        })

    gainers = sorted(results, key=lambda x: x["change%"], reverse=True)[:10]
    losers = sorted(results, key=lambda x: x["change%"])[:10]

    return jsonify({
        "gainers": gainers,
        "losers": losers
    })


if __name__ == "__main__":
    app.run(debug=True)