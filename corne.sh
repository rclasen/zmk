#!/usr/bin/env bash

set -e

. activate.sh

cd app

halves=(left right)

for half in "${halves[@]}"; do
	west build -d "build/splitkb_aurora_corne_$half" -b nice_nano_v2 -- \
		-DSHIELD="splitkb_aurora_corne_$half" \
		-DZMK_CONFIG="$HOME/git/zmk-config"
done

for half in "${halves[@]}"; do
	echo "# $half:"
	echo " sudo mount /dev/sdb /media/cdrom -ouid=$EUID"
	echo " cp app/build/splitkb_aurora_corne_$half/zephyr/zmk.uf2 /media/cdrom"
	echo " sudo umount /media/cdrom"
done
