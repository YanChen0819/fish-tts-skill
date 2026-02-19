#!/bin/bash
# Fish Audio TTS Script
# Usage: ./tts.sh "text to speak" [output.mp3]
#
# Environment:
#   FISH_API_KEY      - API key (required)
#   FISH_REFERENCE_ID - Voice model ID (default: 0bb80f15ff69492ea36f67174250cdb1)
#   FISH_MODEL        - TTS model (default: s1)
#
# Models:
#   s1         - 最新模型（預設，推薦）
#   speech-1.6 - 舊版模型（備用，某些聲音效果較好）

set -e

TEXT="$1"
OUTPUT="${2:-/tmp/fish_tts_$(date +%s).mp3}"

REFERENCE_ID="${FISH_REFERENCE_ID:-0bb80f15ff69492ea36f67174250cdb1}"
MODEL="${FISH_MODEL:-s1}"

if [ -z "$TEXT" ]; then
    echo "Usage: $0 \"text to speak\" [output.mp3]" >&2
    echo "" >&2
    echo "Environment variables:" >&2
    echo "  FISH_API_KEY       - API key (required)" >&2
    echo "  FISH_REFERENCE_ID  - Voice model ID" >&2
    echo "  FISH_MODEL         - s1 (default) or speech-1.6" >&2
    exit 1
fi

if [ -z "$FISH_API_KEY" ]; then
    echo "Error: FISH_API_KEY not set" >&2
    exit 1
fi

# Escape text for JSON
TEXT_ESCAPED=$(echo "$TEXT" | jq -Rs '.')

# === 預設版本：s1 模型 + 簡單參數 ===
curl -s --request POST \
    --url "https://api.fish.audio/v1/tts" \
    --header "Authorization: Bearer $FISH_API_KEY" \
    --header "Content-Type: application/json" \
    --header "model: $MODEL" \
    --output "$OUTPUT" \
    --data "{
        \"text\": $TEXT_ESCAPED,
        \"reference_id\": \"$REFERENCE_ID\",
        \"format\": \"mp3\"
    }"

# === 備用版本：speech-1.6 舊模型 ===
# 如果預設版本效果不好，可以改用這個：
# MODEL="speech-1.6"
# curl -s --request POST \
#     --url "https://api.fish.audio/v1/tts" \
#     --header "Authorization: Bearer $FISH_API_KEY" \
#     --header "Content-Type: application/json" \
#     --header "model: speech-1.6" \
#     --output "$OUTPUT" \
#     --data "{
#         \"text\": $TEXT_ESCAPED,
#         \"reference_id\": \"$REFERENCE_ID\",
#         \"format\": \"mp3\"
#     }"

# Verify output is valid audio (not error JSON)
if file "$OUTPUT" | grep -q "Audio\|MPEG"; then
    echo "$OUTPUT"
else
    echo "Error: API returned non-audio response:" >&2
    cat "$OUTPUT" >&2
    rm -f "$OUTPUT"
    exit 1
fi
