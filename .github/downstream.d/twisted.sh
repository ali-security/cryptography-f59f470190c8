#!/bin/bash -ex

case "${1}" in
    install)
        git clone https://github.com/twisted/twisted
        cd twisted
        # Pinned to the commit as of the cryptography 42.0.8 release date
        git checkout "$(git rev-list -n 1 --before=2024-06-04T19:53:57Z HEAD)"
        git rev-parse HEAD
        pip install ".[all_non_platform]"
        ;;
    run)
        cd twisted
        python -m twisted.trial -j4 src/twisted
        ;;
    *)
        exit 1
        ;;
esac
