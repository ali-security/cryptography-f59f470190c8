#!/bin/bash -ex

case "${1}" in
    install)
        git clone https://github.com/paramiko/paramiko
        cd paramiko
        # Pinned to the commit as of the cryptography 42.0.8 release date
        git checkout "$(git rev-list -n 1 --before=2024-06-04T19:53:57Z HEAD)"
        git rev-parse HEAD
        pip install -e .
        pip install -r dev-requirements.txt
        ;;
    run)
        cd paramiko
        # https://github.com/paramiko/paramiko/issues/1927
        inv test || inv test
        ;;
    *)
        exit 1
        ;;
esac
