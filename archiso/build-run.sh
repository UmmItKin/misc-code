#!/usr/bin/env bash
set -euo pipefail

dir=${1:?Usage: $0 <build-dir>  # e.g. ~/archlive}
src=/usr/share/archiso/configs/releng

read -rp "Start to build the ISO in $dir? [y/n] " ans
[[ $ans == [Yy]* ]] || exit 1

[[ -f $dir/profiledef.sh ]] || { mkdir -p "$dir"; cp -a "$src"/. "$dir"/; }

read -rp "Additional packages (space-separated, empty=none): " extra
read -ra pkgs <<<"$extra"
for p in "${pkgs[@]}"; do
    grep -qx "$p" "$dir/packages.x86_64" || echo "$p" >> "$dir/packages.x86_64"
done

read -rp "Install NetworkManager? (iwctl/iwd already included) [y/n] " ans
if [[ $ans == [Yy]* ]]; then
    grep -qx networkmanager "$dir/packages.x86_64" || echo networkmanager >> "$dir/packages.x86_64"
fi

if ! command -v run_archiso >/dev/null; then
    read -rp "run_archiso not found. Download deps? [y/n] " ans
    [[ $ans == [Yy]* ]] || exit 1
    pacman -S --needed archiso qemu-desktop edk2-ovmf
fi

mkdir -p "$dir/output" "$dir/work"
mkarchiso -v -w "$dir/work" -o "$dir/output" "$dir"

read -rp "Test out the iso? [y/n] " ans
if [[ $ans == [Yy]* ]]; then
    run_archiso -u -i "$(ls -t "$dir"/output/*.iso | head -1)"
fi
