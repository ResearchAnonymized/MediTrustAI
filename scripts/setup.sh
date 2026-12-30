#!/usr/bin/env bash
set -euo pipefail

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python -m spacy download en_core_web_sm

echo "Setup finished. Start the processing screen with:"
echo "python gui/src/app.py"
