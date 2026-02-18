# Fish Audio TTS Skill for Clawdbot

**繁體中文** | [English](README.md)

🎤 使用 [Fish Audio](https://fish.audio) API 將文字轉換成語音的 Clawdbot Skill。

## 功能

- 高品質中文/英文語音合成
- 支援自訂聲音模型 (reference_id)
- 輸出 MP3 格式

## 安裝

### 1. 複製 Skill 到你的 Clawdbot workspace

```bash
cd /path/to/your/clawd/workspace
mkdir -p skills
git clone https://github.com/YanChen0819/fish-tts-skill.git skills/fish-tts
```

或直接下載：

```bash
mkdir -p skills/fish-tts/scripts
curl -o skills/fish-tts/SKILL.md https://raw.githubusercontent.com/YanChen0819/fish-tts-skill/main/SKILL.md
curl -o skills/fish-tts/scripts/tts.sh https://raw.githubusercontent.com/YanChen0819/fish-tts-skill/main/scripts/tts.sh
chmod +x skills/fish-tts/scripts/tts.sh
```

### 2. 設定環境變數

在你的 Clawdbot 設定中加入 `FISH_API_KEY`：

**方法 A: 直接在 config 中設定**

編輯 `~/.config/clawdbot/config.yaml`：

```yaml
env:
  FISH_API_KEY: "your-api-key-here"
```

**方法 B: 使用系統環境變數**

```bash
export FISH_API_KEY="your-api-key-here"
```

### 3. 取得 Fish Audio API Key

1. 前往 [Fish Audio](https://fish.audio) 註冊帳號
2. 進入 [API Keys 頁面](https://fish.audio/api-keys)
3. 建立新的 API Key
4. 複製並設定到環境變數

## 使用方式

### 與 Clawdbot 對話

跟 Clawdbot 說：

> 請用語音說「你好，今天天氣很好」

或：

> 請用語音朗讀這段文字：...

### 直接呼叫腳本

```bash
# 基本用法（輸出到 /tmp）
./skills/fish-tts/scripts/tts.sh "你好，我是勞大"

# 指定輸出檔案
./skills/fish-tts/scripts/tts.sh "今天天氣很好" output.mp3
```

## 自訂聲音

Fish Audio 支援使用不同的聲音模型。設定環境變數 `FISH_REFERENCE_ID` 來使用自訂聲音：

```bash
export FISH_REFERENCE_ID="your-reference-id"
```

你可以在 [Fish Audio Voice Library](https://fish.audio/voices) 找到各種聲音，或上傳自己的聲音樣本建立專屬模型。

**預設 Reference ID:** `0bb80f15ff69492ea36f67174250cdb1`

## API 參數

腳本使用以下預設參數：

| 參數 | 值 | 說明 |
|------|-----|------|
| model | speech-1.6 | TTS 模型版本 |
| format | mp3 | 輸出格式 |
| mp3_bitrate | 128 | MP3 位元率 |
| normalize | true | 音量正規化 |
| latency | normal | 延遲模式 |

如需調整其他參數（如 temperature、top_p、speed 等），可直接編輯 `scripts/tts.sh`。

完整 API 參數參考：[Fish Audio API Docs](https://docs.fish.audio)

## 需求

- `curl` - HTTP 請求
- `jq` - JSON 處理
- `file` - 檔案類型偵測

## 授權

MIT License

## 相關連結

- [Fish Audio](https://fish.audio)
- [Fish Audio API Docs](https://docs.fish.audio)
- [Clawdbot](https://github.com/clawdbot/clawdbot)
