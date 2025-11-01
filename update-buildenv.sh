#!/bin/bash

set -e

dir="$(pwd)/.venv"
bindir="$dir/bin"

python3 -m venv "$dir"
. "$bindir/activate"

pip install west

west init -l app
west update
west zephyr-export

pip install -r zephyr/scripts/requirements-base.txt

/opt/zephyr-sdk-0.16.3/setup.sh  -c
