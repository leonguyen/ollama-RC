#!/bin/bash

ollama serve &

sleep 10

ollama pull qwen3:8b

wait