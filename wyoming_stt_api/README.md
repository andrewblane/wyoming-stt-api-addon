# Home Assistant Add-on: Speech-to-text API

![Supports aarch64 Architecture][aarch64-shield] ![Supports amd64 Architecture][amd64-shield]

Home Assistant add-on that uses [wyoming-stt-api](https://github.com/gabrielwong159/wyoming-stt-api) for speech-to-text.

[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg

## Prerequisites

Before following the setup instructions, ensure that you have these set up:
1. Installed the [Wyoming integration](https://www.home-assistant.io/integrations/wyoming/)
2. Installed this add-on
3. Set up a local Assist pipeline using the [Home Assistant documentation](https://www.home-assistant.io/voice_control/voice_remote_local_assistant/)

## Setup

1. Sign up for an account on [OpenAI](https://platform.openai.com/docs/overview) or [OpenRouter](https://openrouter.ai) to get an API key.
2. Add your API key to the add-on configuration, select your preferred model, and start the add-on.
3. Go to the Wyoming integration page, click on "Add service", then "Set up another instance of Wyoming Protocol".
4. When prompted, set the "Host" to `127.0.0.1` (or add-on hostname) and the "Port" to `10300`. If successful, you should see a service named "Speech-to-text API".
5. Go to "Settings > Voice assistants" and select your local voice assistant. Change the "Speech-to-text" method to "Speech-to-text API".

https://github.com/user-attachments/assets/f9b5cb30-790f-47a1-9c01-67a499462395

## Configuration

| Option | Description |
| --- | --- |
| `stt_provider` | STT provider (`openai` or `openrouter`). Auto-detected if omitted based on which API key is configured. |
| `openai_api_key` | API key from the OpenAI developer platform. |
| `openai_model` | OpenAI transcription model. Leave empty to use `gpt-transcribe`. |
| `openai_language` | Fallback language for OpenAI as an ISO 639-1 code (e.g. `en`). |
| `openrouter_api_key` | API key from the OpenRouter developer platform. |
| `openrouter_model` | OpenRouter transcription model (e.g. `openai/whisper-large-v3-turbo`). |
| `openrouter_language` | Fallback language for OpenRouter as an ISO 639-1 code. |
| `max_audio_duration_s` | Longest utterance sent for transcription, in seconds. |
