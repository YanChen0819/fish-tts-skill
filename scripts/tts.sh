#!/bin/bash
# Fish Audio TTS Script (Updated for API v1 - s1 model)
# Usage: ./tts.sh "text to speak" [output.mp3] [speed] [volume]
#
# Parameters:
#   text     - Text to convert to speech (required)
#   output   - Output file path (default: /tmp/fish_tts_<timestamp>.mp3)
#   speed    - Speech speed 0.5-2.0 (default: 1.0)
#   volume   - Volume 0.1-2.0 (default: 1.0)
#
# Environment:
#   FISH_API_KEY      - API key (required)
#   FISH_REFERENCE_ID - Voice model ID (default: 0bb80f15ff69492ea36f67174250cdb1)
#   FISH_MODEL        - TTS model: s1, speech-1.6, speech-1.5 (default: s1)
#   FISH_TEMPERATURE  - Expressiveness 0-1 (default: 0.7)

set -e

TEXT="$1"
OUTPUT="${2:-/tmp/fish_tts_$(date +%s).mp3}"
SPEED="${3:-1.0}"
VOLUME="${4:-1.0}"

REFERENCE_ID="${FISH_REFERENCE_ID:-0bb80f15ff69492ea36f67174250cdb1}"
MODEL="${FISH_MODEL:-s1}"
TEMPERATURE="${FISH_TEMPERATURE:-0.7}"

if [ -z "$TEXT" ]; then
    echo "Usage: $0 \"text to speak\" [output.mp3] [speed] [volume]" >&2
    echo "" >&2
    echo "Environment variables:" >&2
    echo "  FISH_API_KEY       - API key (required)" >&2
    echo "  FISH_REFERENCE_ID  - Voice model ID" >&2
    echo "  FISH_MODEL         - s1 (default), speech-1.6, speech-1.5" >&2
    echo "  FISH_TEMPERATURE   - Expressiveness 0-1 (default: 0.7)" >&2
    exit 1
fi

if [ -z "$FISH_API_KEY" ]; then
    echo "Error: FISH_API_KEY not set" >&2
    exit 1
fi

# Escape text for JSON
TEXT_ESCAPED=$(echo "$TEXT" | jq -Rs '.')

curl -s --request POST \
    --url "https://api.fish.audio/v1/tts" \
    --header "Authorization: Bearer $FISH_API_KEY" \
    --header "Content-Type: application/json" \
    --header "model: $MODEL" \
    --output "$OUTPUT" \
    --data "{
        \"text\": $TEXT_ESCAPED,
        \"reference_id\": \"$REFERENCE_ID\",
        \"format\": \"mp3\",
        \"mp3_bitrate\": 128,
        \"normalize\": true,
        \"latency\": \"normal\",
        \"temperature\": $TEMPERATURE,
        \"top_p\": 0.7,
        \"repetition_penalty\": 1.2,
        \"prosody\": {
            \"speed\": $SPEED,
            \"volume\": $VOLUME
        }
    }"

# Verify output is valid audio (not error JSON)
if file "$OUTPUT" | grep -q "Audio\|MPEG"; then
    echo "$OUTPUT"
else
    echo "Error: API returned non-audio response:" >&2
    cat "$OUTPUT" >&2
    rm -f "$OUTPUT"
    exit 1
fi
