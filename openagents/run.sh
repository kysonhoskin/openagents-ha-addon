#!/usr/bin/with-contenv bashio

bashio::log.info "Starting OpenAgents Launcher add-on..."

# Persist data
export HOME=/data
export OPENAGENTS_HOME=/data/.openagents
mkdir -p "$OPENAGENTS_HOME"

# Optional: set API keys from config into environment
if bashio::config.has_value 'openai_api_key'; then
  export OPENAI_API_KEY="$(bashio::config 'openai_api_key')"
fi
if bashio::config.has_value 'anthropic_api_key'; then
  export ANTHROPIC_API_KEY="$(bashio::config 'anthropic_api_key')"
fi
if bashio::config.has_value 'gemini_api_key'; then
  export GEMINI_API_KEY="$(bashio::config 'gemini_api_key')"
fi
if bashio::config.has_value 'grok_api_key'; then
  export XAI_API_KEY="$(bashio::config 'grok_api_key')"
fi

# Pair if a code was provided
PAIRING_CODE=$(bashio::config 'pairing_code')
if [ -n "$PAIRING_CODE" ]; then
  bashio::log.info "Pairing with workspace using provided code..."
  agn node connect "$PAIRING_CODE" || bashio::log.warning "Pairing failed or already paired. Check logs."
fi

# Start the OpenAgents daemon in the background
bashio::log.info "Starting OpenAgents daemon..."
agn up --foreground &
AGN_PID=$!

# Start web terminal (ttyd) so you can manage agents from the HA sidebar
WEB_PASS=$(bashio::config 'web_terminal_password')
bashio::log.info "Starting web terminal on port 7681..."
ttyd -p 7681 -c "admin:$WEB_PASS" bash &

# Keep the container alive
wait $AGN_PID
