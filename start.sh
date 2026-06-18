#!/bin/bash

ollama serve &

sleep 15

ollama pull qwen3:4b

export OLLAMA_BASE_URL=http://127.0.0.1:11434

/app/open-webui serve --host 0.0.0.0 --port 8080