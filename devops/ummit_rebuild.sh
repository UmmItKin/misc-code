#!/usr/bin/env bash

log_file='/var/log/ctf_rebuild.log'
target_dirs=(
	'/path/of/your/challenge'
)

log_msg() {
	local msg=$1
	printf '%(%Y-%m-%d %H:%M:%S)T - %s\n' -1 "$msg" >> "$log_file"
}

rebuild_env() {
	local dir=$1
	if [[ ! -d $dir ]]; then
		log_msg "error: directory not found $dir"
		return 1
	fi

	log_msg "starting rebuild: $dir"
	
	cd "$dir" || {
		log_msg "error: ailed to cd into $dir"
		return 1
	}

	docker compose down -v >> "$log_file" 2>&1
	docker compose build --no-cache >> "$log_file" 2>&1
	docker compose up -d >> "$log_file" 2>&1

	log_msg "successfully rebuilt: $dir"
}

log_msg '--- CTF auto-rebuild started ---'

for target in "${target_dirs[@]}"; do
	rebuild_env "$target"
done

log_msg '--- CTF auto-rebuild finished ---'
printf '\n' >> "$log_file"
