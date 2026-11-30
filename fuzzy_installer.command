#!/bin/bash

# Moved to macos/install.command. This keeps older install commands working.
exec /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/macos/install.command)" _ "$@"
