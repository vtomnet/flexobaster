#!/bin/bash
set -euxo pipefail
cp "${0%/*}/ghostty/flexobaster Light" "$HOME/.config/ghostty/themes/"
cp "${0%/*}/nvim/flexobaster.lua" "$HOME/.config/nvim/lua/"
