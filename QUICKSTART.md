# Open SWE - Quick Start Guide

## 🚀 Start Here

### 1. Load Environment Variables
```bash
source scripts/setup-env.sh
```

This loads:
- ✅ MiniMax-M2 API key (primary provider)
- ✅ Firecrawl API key
- ✅ Groq API key
- ✅ Moonshot AI API key
- ✅ Z.AI API key
- ✅ Hugging Face API key
- ✅ Perplexity API key
- ✅ Brave Search API key
- ✅ Jina API key
- ✅ Serper API key
- ✅ Tavily API key

### 2. Install Dependencies
```bash
yarn install
```

### 3. Build Packages
```bash
yarn build --filter=@openswe/shared
yarn build --filter=@openswe/open-swe
```

### 4. Start Development
```bash
# Option A: Start all services
yarn dev

# Option B: Start specific service
yarn dev --filter=@openswe/open-swe  # Agent
yarn dev --filter=@openswe/web       # Web UI
```

### 5. Run Tests
```bash
yarn test
```

---

## 📋 Quick Commands

```bash
# Load environment and start agent
source scripts/setup-env.sh && yarn dev --filter=@openswe/open-swe

# Load environment and run tests
source scripts/setup-env.sh && yarn test

# Load environment and build everything
source scripts/setup-env.sh && yarn build

# Check environment setup
bash scripts/setup-env.sh

# Load only MiniMax key (minimal)
source scripts/load-minimax-key.sh
```

---

## 🔧 Configuration

### Provider Priority
1. **minimax** (minimax-m2) ← Primary
2. **openai** (gpt-5-codex)
3. **anthropic** (claude-opus-4-5)
4. **google-genai** (gemini-3-pro-preview)

### Model Settings
- **Model**: minimax-m2 (all tasks)
- **Temperature**: 0 (deterministic)
- **Max Tokens**: 10,000

### Environment File Locations
```
apps/open-swe/.env       - Agent configuration
apps/web/.env            - Web UI configuration
apps/cli/.env            - CLI configuration
```

**Note**: API keys are loaded dynamically from `/adapt/secrets/m2.env` via setup scripts. Do not hardcode keys in `.env` files.

---

## 📚 Documentation

- **SETUP_SUMMARY.md** - Complete setup guide
- **CLAUDE.md** - Developer onboarding
- **ops/ops_history.md** - Detailed change log
- **ops/decision.log** - Architecture decisions

---

## 🆘 Troubleshooting

**Environment not loaded?**
```bash
source scripts/setup-env.sh
```

**Build fails?**
```bash
yarn clean && yarn install && yarn build
```

**Tests fail?**
```bash
source scripts/setup-env.sh && yarn test --filter=@openswe/open-swe
```

**Need to verify setup?**
```bash
bash scripts/setup-env.sh
```

---

## ✅ Verification Checklist

- [ ] Setup script loads successfully
- [ ] MINIMAX_API_KEY is set
- [ ] Dependencies install without errors
- [ ] Packages build successfully
- [ ] Tests pass
- [ ] Development server starts

---

**Last Updated**: 2025-11-25 16:40 UTC
