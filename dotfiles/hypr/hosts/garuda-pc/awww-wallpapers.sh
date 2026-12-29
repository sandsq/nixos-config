#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob nocaseglob

BASE=$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")
FIXED_MONITOR='DP-3'
FIXED_IMAGE="$BASE/pastel_iso_rgb_1_0_2_nochar_1440p.png"
SLIDESHOW_MONITOR='DP-2'
WALLPAPER_DIR="$BASE/wallpapers"
INTERVAL=60
FADE_SECONDS=2

set_wallpaper() {
    awww img --outputs "$1" --resize crop \
        --transition-type fade --transition-duration "$FADE_SECONDS" "$2"
}

fixed_set=false
previous=''
declare -A shown=()
while true; do
    # Autostart may launch this before the daemon is ready.
    if ! outputs=$(awww query 2>/dev/null); then
        fixed_set=false
        sleep 1
        continue
    fi

    if ! grep -Eq "(^|:[[:space:]]+)$FIXED_MONITOR:" <<< "$outputs"; then
        fixed_set=false
    elif [[ $fixed_set == false ]]; then
        if set_wallpaper "$FIXED_MONITOR" "$FIXED_IMAGE"; then
            fixed_set=true
        fi
    fi

    if grep -Eq "(^|:[[:space:]]+)$SLIDESHOW_MONITOR:" <<< "$outputs"; then
        images=()
        choices=()
        for image in "$WALLPAPER_DIR"/*.{png,jpg,jpeg,webp,gif,bmp,tif,tiff}; do
            [[ -f $image ]] || continue
            images+=("$image")
            [[ -n ${shown[$image]:-} ]] || choices+=("$image")
        done
        if (( ${#images[@]} > 0 )); then
            if (( ${#choices[@]} == 0 )); then
                # Start a new cycle, avoiding an immediate repeat at the boundary.
                shown=()
                for image in "${images[@]}"; do
                    [[ $image == "$previous" ]] || choices+=("$image")
                done
                (( ${#choices[@]} > 0 )) || choices=("${images[@]}")
            fi
            selected=${choices[RANDOM % ${#choices[@]}]}
            if set_wallpaper "$SLIDESHOW_MONITOR" "$selected"; then
                shown["$selected"]=1
                previous=$selected
            fi
        else
            printf 'No supported images in %s\n' "$WALLPAPER_DIR" >&2
        fi
    fi
    sleep "$INTERVAL"
done
