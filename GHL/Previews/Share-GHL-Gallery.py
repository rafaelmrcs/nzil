"""Run the NZIL preview gallery locally. Wi-Fi sharing starts only on request."""
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
import ipaddress
import json
import secrets
import socket
import sys
import threading
import time
import webbrowser

ROOT = Path(__file__).resolve().parent


class Server(HTTPServer):
    def get_request(self):
        conn, addr = super().get_request()
        conn.settimeout(3)
        return conn, addr

    def handle_error(self, request, client_address):
        print("Request interrupted.")


class Gallery(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass  # Never put the access link in the request log.

    def send(self, payload, kind):
        self.send_response(200)
        self.send_header("Content-Type", kind + "; charset=utf-8")
        self.send_header("Content-Length", str(len(payload)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header("X-Frame-Options", "DENY")
        self.end_headers()
        self.wfile.write(payload)

    def do_GET(self):
        if self.headers.get("Host") != self.server.host:
            return self.send_error(404)
        if self.path == self.server.key:
            if self.server is not control and time.monotonic() >= deadline:
                return self.send_error(410)
            self.send((ROOT / "GHL-page-previews.html").read_bytes(), "text/html")
        elif self.server is control and self.path == control.key + "GHL-preview-links.csv":
            self.send((ROOT / "GHL-preview-links.csv").read_bytes(), "text/csv")
        else:
            self.send_error(404)

    def do_POST(self):
        global shared, deadline, expiry
        if (self.server is not control or self.headers.get("Host") != control.host
                or self.headers.get("Origin") != "http://" + control.host):
            return self.send_error(403)
        message = "Wi-Fi sharing is off."
        if self.path == control.key + "start":
            if not shared:
                try:
                    # UDP routing lookup only. No packet is sent.
                    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
                        sock.connect(("192.0.2.1", 80))
                        address = sock.getsockname()[0]
                    ip = ipaddress.ip_address(address)
                    if not any(ip in ipaddress.ip_network(net) for net in
                               ("10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16")):
                        raise OSError
                    shared = make_server(address)
                    deadline = time.monotonic() + 7200
                    expiry = int((time.time() + 7200) * 1000)
                    threading.Thread(target=shared.serve_forever, daemon=True).start()
                    print("Sharing enabled for up to two hours.", flush=True)
                except OSError:
                    message = "Could not start sharing. Check your local network connection."
        elif self.path == control.key + "stop":
            stop()
        elif self.path != control.key + "status":
            return self.send_error(404)
        self.send(json.dumps(dict(url=shared.url if shared else "", expires=expiry,
                                  message=message)).encode(), "application/json")


def make_server(ip):
    server = Server((ip, 0), Gallery)
    server.host = "%s:%s" % server.server_address
    server.key = "/" + secrets.token_hex(16) + "/"
    server.url = "http://" + server.host + server.key
    return server


def stop():
    global shared
    if shared:
        shared.shutdown()
        shared.server_close()
        shared = None
        print("Sharing stopped.", flush=True)


if __name__ == "__main__":
    shared = None
    deadline = expiry = 0
    with make_server("127.0.0.1") as control:
        control.timeout = 1
        print("Open", control.url, flush=True)
        print("Keep this window open. Close it to stop the gallery and sharing.")
        if "--no-browser" not in sys.argv:
            webbrowser.open(control.url)
        try:
            while True:
                control.handle_request()
                if shared and time.monotonic() >= deadline:
                    stop()
        except KeyboardInterrupt:
            pass
        finally:
            stop()

