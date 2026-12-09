#!/bin/bash -ex

case "${1}" in
    install)
        git clone https://github.com/certbot/josepy
        cd josepy
        # Pinned to the commit as of the cryptography 42.0.8 release date
        git checkout "$(git rev-list -n 1 --before=2024-06-04T19:53:57Z HEAD)"
        git rev-parse HEAD
        # Poetry release current at the cryptography 42.0.8 release date (bundles `poetry export`)
        curl -sSL https://install.python-poetry.org | POETRY_VERSION=1.8.3 python3 -
        "${HOME}/.local/bin/poetry" export -f constraints.txt --dev --without-hashes -o constraints.txt
        pip install -e . pytest -c constraints.txt
        ;;
    run)
        cd josepy
        pytest tests
        ;;
    *)
        exit 1
        ;;
esac
