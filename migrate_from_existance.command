#!/bin/bash

# Moved to macos/migrate_from_existance.command. This keeps older install commands working.
exec /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Fuzzy-Team/macro-auto-install/refs/heads/main/macos/migrate_from_existance.command)" _ "$@"
