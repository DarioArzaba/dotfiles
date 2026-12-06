#!/usr/bin/env bash
# Runs after every `chezmoi apply`: report what is (not) set up. Never fails the apply.
echo "==> [99] check-setup"
"$HOME/.local/bin/check-setup" || true
