#!/bin/bash
# OGPT Engine - Startup Script v1.2 (with long timeout + virtualenv)

# 1. Set the Environment
cd /home/www/ogpt_stack/backend

# 2. Activate the virtual environment
source /home/www/ogpt_stack/backend/venv/bin/activate

# 3. (Optional) Any environment variables for Ollama or backend can go here
# export OLLAMA_HOST=http://127.0.0.1:11434

# 4. Start the Server with long timeout
echo "🚀 Launching OGPT Engine on port 5006 (with 900s timeout)..."

exec gunicorn --workers 3 --preload \
    --bind 0.0.0.0:5006 --timeout 900 \
    --access-logfile /home/www/ogpt_stack/backend/gunicorn_access.log \
    --error-logfile /home/www/ogpt_stack/backend/gunicorn_error.log \
    app:app

