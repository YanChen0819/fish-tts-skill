# Fish Audio TTS Skill for Clawdbot

[繁體中文](README.zh-TW.md) | **English**

🎤 A Clawdbot skill for text-to-speech using [Fish Audio](https://fish.audio) API.

## Features

- High-quality Chinese/English speech synthesis
- Custom voice models support (reference_id)
- MP3 output format

## Installation

### 1. Clone the Skill to your Clawdbot workspace

```bash
cd /path/to/your/clawd/workspace
mkdir -p skills
git clone https://github.com/YanChen0819/fish-tts-skill.git skills/fish-tts
```

Or download manually:

```bash
mkdir -p skills/fish-tts/scripts
curl -o skills/fish-tts/SKILL.md https://raw.githubusercontent.com/YanChen0819/fish-tts-skill/main/SKILL.md
curl -o skills/fish-tts/scripts/tts.sh https://raw.githubusercontent.com/YanChen0819/fish-tts-skill/main/scripts/tts.sh
chmod +x skills/fish-tts/scripts/tts.sh
```

### 2. Set Environment Variables

Add `FISH_API_KEY` to your Clawdbot configuration:

**Option A: Set in config file**

Edit `~/.config/clawdbot/config.yaml`:

```yaml
env:
  FISH_API_KEY: "your-api-key-here"
```

**Option B: Use system environment variable**

```bash
export FISH_API_KEY="your-api-key-here"
```

### 3. Get Fish Audio API Key

1. Sign up at [Fish Audio](https://fish.audio)
2. Go to [API Keys page](https://fish.audio/api-keys)
3. Create a new API Key
4. Copy and set it as environment variable

## Usage

### With Clawdbot

Ask Clawdbot:

> Please say "Hello, how are you?" in voice

Or:

> Read this text aloud: ...

### Direct Script Call

```bash
# Basic usage (outputs to /tmp)
./skills/fish-tts/scripts/tts.sh "Hello, this is a test"

# Specify output file
./skills/fish-tts/scripts/tts.sh "The weather is nice today" output.mp3
```

## Custom Voice

Fish Audio supports different voice models. Set `FISH_REFERENCE_ID` environment variable to use a custom voice:

```bash
export FISH_REFERENCE_ID="your-reference-id"
```

Browse voices at [Fish Audio Voice Library](https://fish.audio/voices), or upload your own voice samples to create a custom model.

**Default Reference ID:** `0bb80f15ff69492ea36f67174250cdb1`

## API Parameters

The script uses these default parameters:

| Parameter | Value | Description |
|-----------|-------|-------------|
| model | speech-1.6 | TTS model version |
| format | mp3 | Output format |
| mp3_bitrate | 128 | MP3 bitrate |
| normalize | true | Volume normalization |
| latency | normal | Latency mode |

To customize other parameters (temperature, top_p, speed, etc.), edit `scripts/tts.sh` directly.

Full API reference: [Fish Audio API Docs](https://docs.fish.audio)

## Requirements

- `curl` - HTTP requests
- `jq` - JSON processing
- `file` - File type detection

## License

MIT License

## Links

- [Fish Audio](https://fish.audio)
- [Fish Audio API Docs](https://docs.fish.audio)
- [Clawdbot](https://github.com/clawdbot/clawdbot)
