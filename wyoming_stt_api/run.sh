#!/usr/bin/with-contenv bashio

if bashio::config.has_value 'stt_provider'; then
    export STT_PROVIDER=$(bashio::config 'stt_provider')
fi

# OpenAI configuration
if bashio::config.has_value 'openai_api_key'; then
    export OPENAI_API_KEY=$(bashio::config 'openai_api_key')
fi

if bashio::config.has_value 'openai_model'; then
    export OPENAI_MODEL=$(bashio::config 'openai_model')
fi

if bashio::config.has_value 'openai_language'; then
    export OPENAI_LANGUAGE=$(bashio::config 'openai_language')
fi

# OpenRouter configuration
if bashio::config.has_value 'openrouter_api_key'; then
    export OPENROUTER_API_KEY=$(bashio::config 'openrouter_api_key')
fi

if bashio::config.has_value 'openrouter_model'; then
    export OPENROUTER_MODEL=$(bashio::config 'openrouter_model')
fi

if bashio::config.has_value 'openrouter_language'; then
    export OPENROUTER_LANGUAGE=$(bashio::config 'openrouter_language')
fi

export MAX_AUDIO_DURATION_S=$(bashio::config 'max_audio_duration_s')

python -m wyoming_stt_api
