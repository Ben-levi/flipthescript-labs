#!/usr/bin/env bash
# רץ פעם אחת, כשה-Codespace נוצר.
set -euo pipefail

pip install --user --quiet --disable-pip-version-check "boto3>=1.35" "python-bidi>=0.6,<0.7"

# הודעת פתיחה בכל טרמינל חדש
if ! grep -q "lab welcome" "$HOME/.bashrc" 2>/dev/null; then
  echo 'command -v lab >/dev/null && lab welcome' >> "$HOME/.bashrc"
fi
