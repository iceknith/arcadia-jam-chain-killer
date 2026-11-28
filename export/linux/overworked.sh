#!/bin/sh
printf '\033c\033]0;%s\a' overworkeds
base_path="$(dirname "$(realpath "$0")")"
"$base_path/overworked.x86_64" "$@"
