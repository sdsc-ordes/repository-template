#!/usr/bin/env bash
# shellcheck disable=SC1091

set -e
set -u

ROOT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
. "$ROOT_DIR/tools/ci/general.sh"

# Link `$1` to `$2`, but keep `$2` if it is not a symlink.
function link() {
    if [ -e "$2" ] && [ ! -L "$2" ]; then
        ci::print_warn "Not linking '$2': file exists and is not a symlink."
        return
    fi
    ln -sfn "$1" "$2"
}

function link_config_files() {
    cd "$ROOT_DIR"

    ci::print_info "Linking configs files to root."

    link "tools/configs/prettier/prettierrc.yaml" ".prettierrc.yaml"
    link "tools/configs/typos/typos.toml" ".typos.toml"
    link "tools/configs/yamllint/yamllint.yaml" ".yamllint.yaml"
}

link_config_files
