from flask import Flask, request
app = Flask(__name__)
@app.route("/",methods=["GET"])
def hello():
    """Regresa los parametros HTTP obtenidos"""
    who = request.args.get("who","world")
    return f"Hello {who}!\n"

    #Usar solo cuando se corre localmente, cuando se despligue en Cloud Run,
    #Un servidor de procesos como Gunicorn sirve  para el app
if __name__ == "__main_d_":
    app.run(host="localhost", port=8080, debug=true)
