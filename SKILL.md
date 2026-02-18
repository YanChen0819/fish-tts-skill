---
name: fish-tts
description: Text-to-speech using Fish Audio API. Use when user requests audio, voice, TTS, or wants text read aloud. Returns audio file path.
---

# Fish Audio TTS

Generate speech from text using Fish Audio's TTS API (s1 model).

## Quick Usage

```bash
./scripts/tts.sh "要轉換的文字" [output.mp3] [speed] [volume]
```

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `FISH_API_KEY` | ✅ | - | Fish Audio API key |
| `FISH_REFERENCE_ID` | ❌ | `0bb80f15ff69492ea36f67174250cdb1` | Voice model ID |
| `FISH_MODEL` | ❌ | `s1` | Model: `s1` (推薦), `speech-1.6`, `speech-1.5` |
| `FISH_TEMPERATURE` | ❌ | `0.7` | 表現力 0-1 (越高越有變化) |

## Parameters

| Position | Name | Default | Description |
|----------|------|---------|-------------|
| 1 | text | (required) | 要轉換的文字 |
| 2 | output | `/tmp/fish_tts_<timestamp>.mp3` | 輸出檔案路徑 |
| 3 | speed | `1.0` | 語速 0.5-2.0 |
| 4 | volume | `1.0` | 音量 0.1-2.0 |

## Examples

```bash
# 基本用法
./scripts/tts.sh "你好，我是勞大"

# 指定輸出檔案
./scripts/tts.sh "今天天氣很好" weather.mp3

# 調整語速 (1.2x 較快)
./scripts/tts.sh "快一點說話" fast.mp3 1.2

# 調整語速和音量
./scripts/tts.sh "大聲且快速" loud.mp3 1.3 1.5

# 使用不同的聲音模型
FISH_REFERENCE_ID="your-model-id" ./scripts/tts.sh "換個聲音"

# 更有表現力的語音
FISH_TEMPERATURE=0.9 ./scripts/tts.sh "這是很興奮的語氣！"
```

## API Parameters

腳本使用以下 API 參數：

```json
{
  "text": "輸入文字",
  "reference_id": "聲音模型 ID",
  "format": "mp3",
  "mp3_bitrate": 128,
  "normalize": true,
  "latency": "normal",
  "temperature": 0.7,
  "top_p": 0.7,
  "repetition_penalty": 1.2,
  "prosody": {
    "speed": 1.0,
    "volume": 1.0
  }
}
```

## Models

| Model | Description |
|-------|-------------|
| `s1` | 最新推薦模型，效果最好 |
| `speech-1.6` | 舊版穩定模型 |
| `speech-1.5` | 更舊版本 |

## Output

成功時輸出檔案路徑到 stdout，可用於後續處理：

```bash
OUTPUT=$(./scripts/tts.sh "測試")
echo "Audio saved to: $OUTPUT"
```

## Limitations

- 文字長度依 API 限制
- 輸出格式為 MP3 (128kbps)
- 需要有效的 FISH_API_KEY
