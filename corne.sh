#!/usr/bin/env bash

set -e

. activate.sh

cd app

: "${dev:="/dev/sdb"}"
: "${mnt:="/media/cdrom"}"
: "${flash:=""}"

flash(){
	local half="$1"

	while : ; do
		read -r -p "hit enter to flash $half ($dev):"

		sudo mount "$dev" "$mnt" -ouid=$EUID || continue
		cp "build/splitkb_aurora_corne_$half/zephyr/zmk.uf2" \
			"$mnt" || continue
		sudo umount "$mnt" || true
		break
	done
}

halves=(left right)

for half in "${halves[@]}"; do
	west build -d "build/splitkb_aurora_corne_$half" -b nice_nano_v2 -- \
		-DSHIELD="splitkb_aurora_corne_$half" \
		-DZMK_CONFIG="$HOME/git/zmk-config"

	[ -n "$flash" ] || continue
	flash "$half"

done

for half in "${halves[@]}"; do
	echo "# $half:"
	echo " sudo mount '$dev' '$mnt' -ouid=$EUID"
	echo " cp app/build/splitkb_aurora_corne_$half/zephyr/zmk.uf2 '$mnt'"
	echo " sudo umount '$mnt'"
done
