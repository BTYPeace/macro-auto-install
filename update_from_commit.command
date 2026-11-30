#!/bin/bash

# Moved to macos/update_from_commit.command. This keeps older install commands working.
exec /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/macos/update_from_commit.command)" _ "$@"
