#!/bin/bash -ex

case "${1}" in
    install)
        git clone https://github.com/mitmproxy/mitmproxy
        cd mitmproxy
        # Pinned to the commit as of the cryptography 42.0.8 release date
        git checkout "$(git rev-list -n 1 --before=2024-06-04T19:53:57Z HEAD)"
        git rev-parse HEAD
        pip install -e ".[dev]"
        ;;
    run)
        cd mitmproxy
        pytest test
        ;;
    *)
        exit 1
        ;;
esac
