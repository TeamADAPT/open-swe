#!/bin/bash
# Script to load MiniMax API key from /adapt/secrets/m2.env
# This ensures the key is loaded dynamically without hardcoding it in .env files

# Set the source file path
SECRETS_FILE="/adapt/secrets/m2.env"

# Check if the secrets file exists
if [ ! -f "$SECRETS_FILE" ]; then
    echo "Error: Secrets file not found at $SECRETS_FILE"
    exit 1
fi

# Extract the MiniMax API key from the secrets file
# The key is stored as MiniMax_M2_CODE_PLAN_API_KEY
MINIMAX_API_KEY=$(grep "^MiniMax_M2_CODE_PLAN_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')

# Check if the key was found
if [ -z "$MINIMAX_API_KEY" ]; then
    echo "Error: MiniMax_M2_CODE_PLAN_API_KEY not found in $SECRETS_FILE"
    exit 1
fi

# Export the key as MINIMAX_API_KEY (the name expected by Open SWE)
export MINIMAX_API_KEY

echo "✅ MiniMax API key loaded successfully from $SECRETS_FILE"
echo "   Key preview: ${MINIMAX_API_KEY:0:20}..."

# Also export other useful keys from the secrets file
export FIRECRAWL_API_KEY=$(grep "^FIRECRAWL_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
export GROQ_API_KEY=$(grep "^GROQ_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
export MOONSHOT_AI_API_KEY=$(grep "^MOONSHOT_AI_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')

echo "✅ Additional API keys loaded:"
echo "   - Firecrawl: ${FIRECRAWL_API_KEY:0:15}..."
echo "   - Groq: ${GROQ_API_KEY:0:15}..."
echo "   - Moonshot AI: ${MOONSHOT_AI_API_KEY:0:15}..."

# Return success
exit 0
