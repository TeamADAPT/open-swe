# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common Commands

Always run commands from the repository root using Turbo orchestration:

```bash
# Installation
yarn install

# Development
yarn dev                          # Start all dev servers
yarn dev --filter=@openswe/web    # Start specific app

# Building
yarn build                        # Build all packages
yarn build --filter=@openswe/shared  # Build specific package

# Code Quality
yarn lint                         # Lint all packages
yarn lint:fix                     # Fix linting issues
yarn format                       # Format code with Prettier
yarn format:check                 # Check formatting

# Testing
yarn test                         # Run all unit tests
yarn test:int                     # Run integration tests (apps/open-swe only)
yarn test:single <file>           # Run specific test file
yarn eval:single                  # Run evaluation tests (apps/open-swe only)

# Utilities
yarn clean                        # Clean all build artifacts
yarn turbo:command <args>         # Pass args directly to Turbo
```

## Repository Structure

This is a **Yarn workspace monorepo** with Turbo build orchestration. Key apps:

**apps/open-swe** - Core LangGraph agent application
- Location: `/adaptai/projects/open-swe/apps/open-swe/`
- Purpose: Main LangChain/LangGraph agent that autonomously understands codebases, creates plans, and executes code changes
- Language: TypeScript with strict mode
- Testing: Jest with ESM support
- CLI dev command: `yarn dev` (uses LangGraph CLI)

**apps/web** - Next.js 15 web interface
- Location: `/adaptai/projects/open-swe/apps/web/`
- Purpose: React 19 frontend UI with Shadcn UI components and Tailwind CSS
- Framework: Next.js 15, React 19, TypeScript
- Commands: `yarn dev`, `yarn build`, `yarn start`

**apps/cli** - Command-line interface
- Location: `/adaptai/projects/open-swe/apps/cli/`
- Purpose: CLI tool for interacting with Open SWE

**packages/shared** - Common utilities
- Location: `/adaptai/projects/open-swe/packages/shared/`
- Purpose: Shared types, constants, and utilities used across apps
- Namespace: `@openswe/shared/*`
- **Must be built before other packages can consume it** (automatically handled by `yarn build` from root)

## High-Level Architecture

Open SWE uses **LangGraph** with three coordinated graphs that work together:

### 1. Manager Graph (Entry Point)
**Location**: `apps/open-swe/src/graphs/manager/index.ts`

First point of contact. Responsibilities:
- Initialize GitHub issue
- Classify incoming messages
- Start planner or create new session

### 2. Planner Graph (Planning Phase)
**Location**: `apps/open-swe/src/graphs/planner/index.ts`

Creates execution plans. Workflow:
- Prepare graph state and initialize sandbox
- Generate plan context (gathers code context)
- Generate detailed execution plan
- Take notes during planning
- Interrupt to allow human review and plan acceptance/editing
- Determine if more context is needed

### 3. Programmer Graph (Execution Phase)
**Location**: `apps/open-swe/src/graphs/programmer/index.ts`

Implements code changes. Workflow:
- Initialize sandbox
- Generate action based on plan
- Take action (execute code changes)
- Route to reviewer subgraph
- Handle errors, request help, or update plans
- Generate conclusion and open PR when complete

### 4. Reviewer Subgraph (Quality Assurance)
**Location**: `apps/open-swe/src/graphs/reviewer/index.ts`

Reviews changes before completion.

**Graph Configuration**: `langgraph.json`
- Defines which graphs to use
- Configures HTTP app endpoints
- Sets authentication paths
- Specifies environment file location

## Key Development Rules

**Package Manager**: Use **Yarn exclusively** (configured in `.yarnrc.yml`) - never npm or other package managers.

**Shared Package**: Before importing from `@openswe/shared`, check if functionality already exists in `packages/shared/src`. Build it first (`yarn build` from root).

**Logging**: Console logging is **prohibited** in the open-swe app (ESLint no-console error). Use the `createLogger` function to create a new logger instance instead.

**TypeScript**: Strict mode is enforced across all packages. Follow existing TypeScript patterns.

**Code Quality**: Run `yarn lint:fix` and `yarn format` before committing.

**Import Paths**: When importing from shared package, use the `@openswe/shared` namespace with specific module paths, e.g., `@openswe/shared/open-swe/types`.

**Build Order**: Shared package must be built before other packages can consume it (handled automatically by Turbo).

## Testing

**Framework**: Jest with TypeScript support via `ts-jest` and ESM module handling.

**Test Types**:
- Unit tests: `*.test.ts` files
- Integration tests: `*.int.test.ts` files

**Configuration**: Located in `apps/open-swe/jest.config.js`
- 20-second timeout for longer-running tests
- Environment variables loaded via dotenv
- ESM module support with `.js` extension mapping
- Path mapping for `@openswe/shared` imports

**Test Patterns**: Focus on testing core business logic, utilities, and agent functionality. Integration tests verify end-to-end workflows.

## Dependencies

**Core Stack**:
- LangChain ecosystem: `@langchain/langgraph`, `@langchain/anthropic` for agent functionality
- Next.js 15 with React 19 for web interface
- Shadcn UI (wrapped Radix UI) and Tailwind CSS for component library
- TypeScript with strict mode
- Jest with ts-jest for testing

**Package Management**: Yarn 3.5.1 with node-modules linker. Dependencies managed per-package, not at root.

## Environment Setup

1. Copy environment file: `cp apps/open-swe/.env.example apps/open-swe/.env`
2. Fill in required values (LLM API keys, GitHub tokens, etc.)
3. Install dependencies: `yarn install`
4. Start development: `yarn dev`

## Architecture Patterns

- **Graph-based workflows**: Each major component (manager, planner, programmer) is a separate LangGraph
- **State management**: Each graph has its own state type defined in `packages/shared/open-swe/*/types`
- **Node organization**: Each graph has `nodes/` directory with individual node implementations
- **Shared utilities**: Common functionality in `packages/shared/src/`
- **Conditional routing**: Graphs use conditional edges to determine next steps based on state

## Important Files

- `langgraph.json` - LangGraph configuration
- `turbo.json` - Turbo build orchestration
- `AGENTS.md` - Detailed agent architecture documentation
- `apps/open-swe/.env.example` - Environment variables template
- `apps/open-swe/src/graphs/*/index.ts` - Graph definitions
- `packages/shared/src/*` - Shared types and utilities
