#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

_thingport_build() {
    chown -R "$app:www-data" "$install_dir"

    pushd "$install_dir/backend"
        ynh_hide_warnings ynh_exec_as_app npm ci --no-audit --no-fund
        ynh_hide_warnings ynh_exec_as_app CHECKPOINT_DISABLE=1 npx prisma generate
        ynh_hide_warnings ynh_exec_as_app npm run build
        ynh_hide_warnings ynh_exec_as_app npm prune --omit=dev --no-audit --no-fund
    popd

    pushd "$install_dir/frontend"
        ynh_hide_warnings ynh_exec_as_app npm ci --no-audit --no-fund
        ynh_hide_warnings ynh_exec_as_app NODE_OPTIONS="--max-old-space-size=2048" npm run build
    popd

    ynh_safe_rm "$install_dir/frontend/node_modules"
    ynh_safe_rm "$install_dir/.npm"
    ynh_safe_rm "$install_dir/.cache"

    chown -R "$app:www-data" "$install_dir"
    chmod -R o-rwx "$install_dir"
}

_thingport_migrate() {
    pushd "$install_dir/backend"
        ynh_hide_warnings ynh_exec_as_app CHECKPOINT_DISABLE=1 npx prisma migrate deploy
    popd
}
