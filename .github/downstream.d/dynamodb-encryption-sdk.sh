#!/bin/bash -ex

case "${1}" in
    install)
        git clone https://github.com/awslabs/aws-dynamodb-encryption-python
        cd aws-dynamodb-encryption-python
        # Pinned to the commit as of the cryptography 42.0.8 release date
        git checkout "$(git rev-list -n 1 --before=2024-06-04T19:53:57Z HEAD)"
        git rev-parse HEAD
        pip install -e .
        pip install -r test/upstream-requirements-py311.txt
        ;;
    run)
        cd aws-dynamodb-encryption-python
        pytest -n auto test/ -m "local and not slow and not veryslow and not nope"
        ;;
    *)
        exit 1
        ;;
esac
