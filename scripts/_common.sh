#!/bin/bash

#=================================================
# COMMON VARIABLES AND FUNCTIONS
#=================================================

normalize_go_mappe_source() {
    # GitHub archives extract as go-mappe-<sha>/ — flatten if needed.
    if [ -f "$install_dir/main.go" ]; then
        return 0
    fi

    local nested
    nested="$(find "$install_dir" -mindepth 2 -maxdepth 2 -name main.go | head -n1 || true)"
    if [ -n "$nested" ]; then
        local nested_dir
        nested_dir="$(dirname "$nested")"
        shopt -s dotglob
        mv "$nested_dir"/* "$install_dir"/
        shopt -u dotglob
        rmdir "$nested_dir" 2>/dev/null || ynh_safe_rm "$nested_dir"
    fi

    if [ ! -f "$install_dir/main.go" ]; then
        ynh_die "main.go missing after source extract — check sources.main url/sha256"
    fi
}

build_mappenwerk() {
    ynh_script_progression "Building Mappenwerk (Go)..."

    normalize_go_mappe_source

    pushd "$install_dir"
        export GOPATH="$install_dir/.gopath"
        export GOCACHE="$install_dir/.gocache"
        export GOTOOLCHAIN=local
        ynh_hide_warnings go build -o "$install_dir/mappenwerk" .
        ynh_safe_rm "$install_dir/.gopath"
        ynh_safe_rm "$install_dir/.gocache"
    popd

    chmod 750 "$install_dir/mappenwerk"
    chown "$app:$app" "$install_dir/mappenwerk"
}

write_app_env() {
    ynh_config_add --template="env" --destination="$install_dir/.env"
    chmod 400 "$install_dir/.env"
    chown "$app:$app" "$install_dir/.env"
}
