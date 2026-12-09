#!/bin/bash -ex

case "${1}" in
    install)
        # Latest pyOpenSSL release as of the cryptography 42.0.8 release date
        VERSION=24.1.0
        git clone https://github.com/pyca/pyopenssl
        cd pyopenssl
        git checkout "$VERSION"
        pip install -e ".[test]"
        ;;
    run)
        cd pyopenssl
        pytest tests
        ;;
    *)
        exit 1
        ;;
esac
