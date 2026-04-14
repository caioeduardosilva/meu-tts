#!/bin/bash
texto=$(xclip -o -selection primary 2>/dev/null)
if [ -z "$texto" ]; then
    echo "Clipboard vazio"
    exit 1
fi

# Escolha a voz que preferir
voice="pt-BR-AntonioNeural"  # ou pt-BR-FranciscaNeural para feminina
edge-tts --text "$texto" --voice "$voice" | play -t mp3 - tempo 1.2 vol 5dB
