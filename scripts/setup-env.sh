#!/bin/bash
# Setup script to load all environment variables for Open SWE
# This script loads secrets from /adapt/secrets/m2.env and injects them into the environment

set -e  # Exit on error

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Open SWE Environment Setup${NC}"
echo "=========================================="

# Set the source file path
SECRETS_FILE="/adapt/secrets/m2.env"

# Check if the secrets file exists
if [ ! -f "$SECRETS_FILE" ]; then
    echo -e "${YELLOW}⚠️  Warning: Secrets file not found at $SECRETS_FILE${NC}"
    echo "   Continuing with existing environment variables..."
else
    echo -e "${GREEN}✅ Loading secrets from: $SECRETS_FILE${NC}"

    # Load MiniMax API key (PRIMARY PROVIDER)
    if grep -q "^MiniMax_M2_CODE_PLAN_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export MINIMAX_API_KEY=$(grep "^MiniMax_M2_CODE_PLAN_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} MiniMax-M2 API Key: ${MINIMAX_API_KEY:0:20}..."
    else
        echo -e "   ${YELLOW}⚠️${NC} MiniMax_M2_CODE_PLAN_API_KEY not found"
    fi

    # Load other useful API keys
    if grep -q "^FIRECRAWL_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export FIRECRAWL_API_KEY=$(grep "^FIRECRAWL_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Firecrawl API Key: ${FIRECRAWL_API_KEY:0:15}..."
    fi

    if grep -q "^GROQ_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export GROQ_API_KEY=$(grep "^GROQ_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Groq API Key: ${GROQ_API_KEY:0:15}..."
    fi

    if grep -q "^MOONSHOT_AI_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export MOONSHOT_AI_API_KEY=$(grep "^MOONSHOT_AI_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Moonshot AI API Key: ${MOONSHOT_AI_API_KEY:0:15}..."
    fi

    if grep -q "^Z_AI_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export Z_AI_API_KEY=$(grep "^Z_AI_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Z.AI API Key: ${Z_AI_API_KEY:0:15}..."
    fi

    if grep -q "^HUGGING_FACE_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export HUGGING_FACE_API_KEY=$(grep "^HUGGING_FACE_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Hugging Face API Key: ${HUGGING_FACE_API_KEY:0:15}..."
    fi

    if grep -q "^PERPLEXITY_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export PERPLEXITY_API_KEY=$(grep "^PERPLEXITY_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Perplexity API Key: ${PERPLEXITY_API_KEY:0:15}..."
    fi

    if grep -q "^BRAVE_SEARCH_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export BRAVE_SEARCH_API_KEY=$(grep "^BRAVE_SEARCH_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Brave Search API Key: ${BRAVE_SEARCH_API_KEY:0:15}..."
    fi

    if grep -q "^JINA_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export JINA_API_KEY=$(grep "^JINA_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Jina API Key: ${JINA_API_KEY:0:15}..."
    fi

    if grep -q "^SERPER_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export SERPER_API_KEY=$(grep "^SERPER_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Serper API Key: ${SERPER_API_KEY:0:15}..."
    fi

    if grep -q "^TAVILY_API_KEY=" "$SECRETS_FILE" 2>/dev/null; then
        export TAVILY_API_KEY=$(grep "^TAVILY_API_KEY=" "$SECRETS_FILE" | cut -d'=' -f2 | tr -d '"')
        echo -e "   ${GREEN}✓${NC} Tavily API Key: ${TAVILY_API_KEY:0:15}..."
    fi
fi

echo ""
echo -e "${GREEN}📋 Environment Configuration:${NC}"
echo "   Provider Priority: minimax → openai → anthropic → google-genai"
echo "   Model: minimax-m2 (all tasks)"
echo "   Temperature: 0 (deterministic)"
echo "   Max Tokens: 10,000"
echo ""

# Check if MINIMAX_API_KEY is set
if [ -z "$MINIMAX_API_KEY" ]; then
    echo -e "${YELLOW}⚠️  WARNING: MINIMAX_API_KEY is not set!${NC}"
    echo "   The system will use fallback providers."
    echo "   To use MiniMax-M2, ensure the key is loaded from $SECRETS_FILE"
else
    echo -e "${GREEN}✅ MiniMax-M2 is configured and ready to use!${NC}"
fi

echo ""
echo "=========================================="
echo -e "${GREEN}✨ Setup complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Run 'yarn install' to install dependencies"
echo "  2. Run 'yarn build' to build packages"
echo "  3. Run 'yarn dev' to start development servers"
echo ""

# If arguments are provided, execute them
if [ $# -gt 0 ]; then
    echo -e "${GREEN}▶️  Executing: $@${NC}"
    exec "$@"
else
    # Keep the environment variables in the current shell
    # This allows the script to be sourced
    if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
        # Script was executed, not sourced
        echo "To keep these environment variables, run:"
        echo "  source $0"
    fi
fi
