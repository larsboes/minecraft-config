"""Forever Atlas: one localhost process for one explicitly selected save."""

import argparse
import concurrent.futures
import json
import mimetypes
import multiprocessing
import shutil
import struct
import subprocess
import threading
import traceback
import zlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

from anvil import checked_level
from game import CATALOG, Game
from surface import surface
from world import DIMENSIONS, dimension, make_copy, protect_import, scan, selection

HERE = Path(__file__).parent


class Atlas:
    def __init__(self, world, ctl):
        self.world = world
        self.game = Game(ctl, world)
        self.dimensions = [
            name
            for name in DIMENSIONS
            if any((dimension(world, name) / "region").glob("r.*.*.mca"))
        ]
        if not self.dimensions or not (world / "level.dat").is_file():
            raise ValueError("Choose an existing Java 26.4.1 Anvil save.")
        checked_level(world)
        self.lock = threading.Lock()
        self.jobs = {"scan": {"state": "idle"}, "copy": {"state": "idle"}}
        self.maps = {}
        self.cache = {}
        self.start("scan", self.rescan)

    def start(self, key, work):
        with self.lock:
            if any(j["state"] in ("scanning", "copying") for j in self.jobs.values()):
                raise ValueError("Wait for the current operation to finish.")
            job = {
                "state": "scanning" if key == "scan" else "copying",
                "done": 0,
                "total": 0,
            }
            self.jobs[key] = job

        def run():
            try:
                work(job)
                job["state"] = "ready"
            except (
                OSError,
                EOFError,
                ValueError,
                RuntimeError,
                LookupError,
                TypeError,
                AttributeError,
                struct.error,
                zlib.error,
                shutil.Error,
            ) as exc:
                traceback.print_exc()
                job.update(state="error", error=str(exc))

        threading.Thread(target=run, daemon=False).start()
        return {"message": "Started."}

    def rescan(self, job):
        job["total"] = sum(
            1
            for name in self.dimensions
            for _ in (dimension(self.world, name) / "region").glob("r.*.*.mca")
        )

        def progress():
            job["done"] += 1

        with concurrent.futures.ProcessPoolExecutor(
            max_workers=4, mp_context=multiprocessing.get_context("spawn")
        ) as pool:
            self.maps = {
                name: scan(self.world, name, CATALOG, pool, progress, self.cache)
                for name in self.dimensions
            }

    def state(self):
        return {
            "world": self.world.name,
            "dimensions": self.dimensions,
            "revisions": {key: view["revision"] for key, view in self.maps.items()},
            "buildings": CATALOG["buildings"],
            "live": None
            if self.jobs["copy"]["state"] == "copying"
            else self.game.live(),
            **self.jobs,
        }

    def view(self, name):
        if name not in self.dimensions or self.jobs["scan"]["state"] != "ready":
            raise ValueError("Wait for a complete scan of this dimension.")
        return self.maps[name]

    def copy(self, data):
        if self.game.live():
            raise ValueError("Close the world and rescan before creating the copy.")
        name = data.get("dimension")
        view = self.view(name)
        chosen = selection(view, data.get("revision"), data.get("chunks"))

        def edit(job):
            # A copy holds the same exclusive session lock as a running game.
            # Never mistake our own lock for Horizon opening this save.
            with self.game.lock:
                job["name"] = make_copy(self.world, name, view["revision"], chosen)

        return self.start("copy", edit)


class Handler(BaseHTTPRequestHandler):
    def reply(self, body, code=200, mime="application/json"):
        if not isinstance(body, bytes):
            body = json.dumps(body, separators=(",", ":"), allow_nan=False).encode()
        self.send_response(code)
        self.send_header("Content-Type", mime)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cross-Origin-Resource-Policy", "same-origin")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header(
            "Content-Security-Policy",
            "default-src 'self'; object-src 'none'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'",
        )
        self.end_headers()
        self.wfile.write(body)

    def dispatch(self):
        app = self.server.atlas
        host = f"localhost:{self.server.server_port}"
        if self.headers.get("Host") != host or self.headers.get(
            "Sec-Fetch-Site"
        ) not in (None, "none", "same-origin"):
            return self.reply({"error": "Use the local Atlas address."}, 403)
        url = urlsplit(self.path)
        if self.command == "GET":
            if url.path in ("/", "/style.css", "/app.js"):
                path = HERE / (url.path[1:] or "index.html")
                return self.reply(
                    path.read_bytes(),
                    mime=mimetypes.guess_type(path)[0] + "; charset=utf-8",
                )
            if url.path == "/api/state":
                return self.reply(app.state())
            if url.path == "/api/map":
                return self.reply(
                    app.view(parse_qs(url.query).get("dimension", [""])[0])
                )
            if url.path == "/favicon.ico":
                return self.reply(b"", 204)
            if url.path == "/api/surface":
                args = parse_qs(url.query)
                name = args["dimension"][0]
                view = app.view(name)
                tx, tz = int(args["x"][0]), int(args["z"][0])
                if max(abs(tx), abs(tz)) > 120000:
                    raise ValueError("Outside world bounds.")
                return self.reply(
                    surface(dimension(app.world, name), view["revision"], tx, tz),
                    mime="image/png",
                )
            if url.path == "/api/village":
                return self.reply(app.game.view())
        elif self.command == "POST":
            if (
                self.headers.get("Origin") != "http://" + host
                or self.headers.get("X-Atlas") != "1"
                or self.headers.get_content_type() != "application/json"
            ):
                return self.reply({"error": "Use the local controls."}, 403)
            n = int(self.headers.get("Content-Length", 0))
            if not 0 < n <= 8_000_000:
                return self.reply({"error": "Invalid request size."}, 413)
            data = json.loads(self.rfile.read(n))
            if not isinstance(data, dict):
                raise ValueError("Expected an object.")
            if url.path == "/api/scan":
                return self.reply(app.start("scan", app.rescan))
            if url.path == "/api/copy":
                return self.reply(app.copy(data))
            if url.path == "/api/action":
                return self.reply(app.game.view(data))
        self.reply({"error": "Not found."}, 404)

    def do_GET(self):
        try:
            self.dispatch()
        except (BrokenPipeError, ConnectionResetError):
            pass
        except (TypeError, ValueError, IndexError, KeyError) as exc:
            self.reply({"error": str(exc)}, 400)
        except (OSError, subprocess.SubprocessError):
            self.reply(
                {
                    "error": "Horizon or the save is unavailable. Check the game before retrying."
                },
                503,
            )

    do_POST = do_GET

    def log_request(self, *args):
        pass


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("world", type=Path)
    parser.add_argument("--ctl", help="Path to horizon-ctl for local village actions")
    parser.add_argument("--port", type=int, default=8734)
    parser.add_argument(
        "--protect-import",
        action="store_true",
        help="Protect all existing terrain in this closed save once, then exit.",
    )
    args = parser.parse_args()
    if args.protect_import:
        try:
            print("Protected imported chunks:", protect_import(args.world.absolute()))
        except (ValueError, OSError, EOFError) as exc:
            parser.error(str(exc))
        raise SystemExit(0)
    with ThreadingHTTPServer(("127.0.0.1", args.port), Handler) as server:
        server.atlas = Atlas(args.world.absolute(), args.ctl)
        print(f"Forever Atlas: http://localhost:{server.server_port}", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass
