"""Runs AeroSpace commands that Karabiner sends as {"run": "<command>"}.

Usage: _aerospace-relay.py <socket to listen on> <path to aerospace>

One command runs at a time, so they always run in the order they were sent.
"""

import json
import os
import socket
import subprocess
import sys

TIMEOUT_SECONDS = 5


def log(message):
    print(message, file=sys.stderr, flush=True)


def listen(path):
    # Only this user may send commands.
    os.umask(0o077)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    # Left over from the last run.
    if os.path.lexists(path):
        os.unlink(path)
    receiver = socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM)
    receiver.bind(path)
    return receiver


def run(aerospace, command):
    try:
        result = subprocess.run(
            [aerospace, "eval", command],
            stdin=subprocess.DEVNULL,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.PIPE,
            timeout=TIMEOUT_SECONDS,
        )
    except (OSError, subprocess.TimeoutExpired) as error:
        log(f"Could not run {command!r}: {error}")
        return
    if result.stderr:
        log(f"{command!r}: {result.stderr.decode(errors='replace').strip()}")


def main():
    _, socket_path, aerospace = sys.argv
    receiver = listen(socket_path)
    while True:
        data = receiver.recv(65536)
        try:
            command = json.loads(data)["run"]
            if not isinstance(command, str):
                raise TypeError
        except (ValueError, TypeError, KeyError):
            log(f"Not a command: {data!r}")
            continue
        run(aerospace, command)


main()
