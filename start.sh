#!/bin/bash
set -e

cd "$(dirname "$0")"

if [ ! -f ".venv312/bin/activate" ]; then
    echo "Python 3.12 environment not found."
    echo "Run the one-time setup first."
    exit 1
fi

source .venv312/bin/activate

echo "Checking dependencies..."

if ! python -c "import streamlit, pandas" 2>/dev/null; then
    python -m pip install -r requirements.txt
fi

echo "Starting Fitness Workout Progress Tracker..."

exec python -m streamlit run app.py
