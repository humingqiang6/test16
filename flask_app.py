from flask import Flask, jsonify
import uuid

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    """
    A Flask route that returns JSON data.
    """
    data = {
        "id": str(uuid.uuid4()),
        "message": "Hello, this is your JSON data!",
        "status": "success"
    }
    return jsonify(data)

if __name__ == '__main__':
    # Run the app on a standard development server
    app.run(debug=True, host='0.0.0.0', port=5000)
