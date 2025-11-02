# Dr. Know - Self-Hosted AI Oracle

A minimal, no-account AI chat interface inspired by Dr. Know from the movie *A.I.*. One question, one answer, pure and simple.

## Architecture

- **Frontend**: Single-page HTML/CSS/JS (Bootstrap) with Matrix-style terminal aesthetic
- **Backend**: Flask API that proxies requests to Ollama
- **AI Engine**: Ollama running locally

## Hardware Requirements

### For Laptops (16GB RAM)
- Model: `mistral:7b-instruct-q4_K_M`
- RAM: 16GB minimum
- Storage: ~5GB for model

### For Servers (32GB+ RAM)
- Model: `ossgpt:20b` (gpt-oss:20b)
- RAM: 32GB minimum  
- Storage: ~12GB for model

## Installation

### 1. Install Ollama
```bash
curl -fsSL https://ollama.com/install.sh | sh
```

### 2. Pull the appropriate model

For laptops:
```bash
ollama pull mistral:7b-instruct-q4_K_M
```

For servers:
```bash
ollama pull gpt-oss:20b
```

### 3. Set up the backend
```bash
cd backend
python3 -m venv venv
source venv/bin/activate
pip install flask flask-cors ollama gunicorn
```

Edit `backend/app.py` and set your model:
- For laptops: `model="mistral:7b-instruct-q4_K_M"`
- For servers: `model="gpt-oss:20b"`

### 4. Start the backend
```bash
./gunicorn_ogpt.sh &
```

The API will run on port 5006.

### 5. Serve the frontend

Simple Python server:
```bash
cd frontend
python3 -m http.server 8080
```

Or use any web server (nginx, Caddy, Apache) to serve the `frontend/` directory and proxy `/api/*` to `localhost:5006`.

## Usage

Open your browser to wherever you're serving the frontend. Type your question and hit ASK (or press Enter).

## Architecture Notes

- No database, no user accounts, no tracking
- Each question is independent (no conversation history)
- Responses are cleaned and formatted for readability
- The backend extracts just the content from Ollama's response objects

## Example Caddy Configuration
```caddy
example.com {
    # Proxy API calls to Flask backend
    handle /api/* {
        reverse_proxy localhost:5006
    }
    
    # Serve static files
    handle {
        root * /path/to/ogpt_stack/frontend
        try_files {path} /index.html
        file_server
    }
}
```

## License

MIT

## Credits

Inspired by Dr. Know from *A.I. Artificial Intelligence* (2001)
