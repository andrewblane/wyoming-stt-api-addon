#!/usr/bin/with-contenv bashio

export OPENAI_API_KEY=$(bashio::config 'openai_api_key')

# An empty value would override the package default rather than fall back to
# it, so leave a variable unset when its option has no value.
if bashio::config.has_value 'openai_model'; then
    export OPENAI_MODEL=$(bashio::config 'openai_model')
fi

if bashio::config.has_value 'openai_language'; then
    export OPENAI_LANGUAGE=$(bashio::config 'openai_language')
fi

export MAX_AUDIO_DURATION_S=$(bashio::config 'max_audio_duration_s')

python -m wyoming_stt_api
