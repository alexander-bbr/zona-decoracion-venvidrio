import argparse
import os
import threading
import time
import uvicorn

def watch_for_shutdown(server, stop_file):
    # Este hilo vigila si el menú .bat pide apagar el servidor
    while not os.path.exists(stop_file):
        time.sleep(0.25)
    server.should_exit = True

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--panel-marker", required=True)
    parser.add_argument("--port", type=int, required=True)
    parser.add_argument("--stop-file", required=True)
    args = parser.parse_args()
    
    # Marcamos el proceso para que el .bat sepa que es nuestro
    os.environ[args.panel_marker] = "1"

    server = uvicorn.Server(
        uvicorn.Config(
            "backend.main:app",  # <--- Adaptado a tu estructura de carpetas
            host="0.0.0.0",
            port=args.port,
        )
    )

    threading.Thread(
        target=watch_for_shutdown,
        args=(server, args.stop_file),
        daemon=True,
    ).start()
    server.run()

if __name__ == "__main__":
    main()