# Claude-NIM: Run Claude Code with Free NVIDIA NIM Models

> **Unlock the full power of Claude Code CLI without subscription costs.** Route Anthropic-compatible requests through NVIDIA's free NIM inference endpoints using LiteLLM as a transparent proxy layer.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Windows-blue)](#system-requirements)
[![LiteLLM](https://img.shields.io/badge/Proxy-LiteLLM-orange)](https://docs.litellm.ai)
[![Models](https://img.shields.io/badge/Models-4%2B-purple)](#available-models)
[![Cost](https://img.shields.io/badge/Cost-Free-brightgreen)](#pricing)
[![Last Updated](https://img.shields.io/badge/Updated-April%202026-blue)](#changelog)

---

## Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [Available Models](#available-models)
- [Configuration](#configuration)
- [Usage Guide](#usage-guide)
- [Model Comparison](#model-comparison)
- [Troubleshooting](#troubleshooting)
- [Advanced Configuration](#advanced-configuration)
- [Security Notes](#security-notes)
- [Performance Tips](#performance-tips)
- [Contributing](#contributing)
- [Changelog](#changelog)
- [License](#license)
- [Acknowledgments](#acknowledgments)

---

## Overview

**Claude-NIM** bridges the gap between Claude Code's Anthropic-compatible API interface and NVIDIA's free NIM (NVIDIA Inference Microservice) model hosting platform. By deploying a lightweight LiteLLM proxy locally, you can:

- **Use Claude Code CLI** with powerful open-weight models at zero cost
- **Switch between models** on-the-fly without changing configuration
- **Access 4+ high-performance models** including GLM-5, Qwen3.5, MiniMax-M2.5, and Nemotron-3
- **Maintain full control** over your API keys and request routing
- **Run entirely locally** with no data sent to third-party proxies

This setup is ideal for developers who want the Claude Code experience — agentic coding, file editing, terminal integration — without the subscription overhead.

---

## Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                        Your Windows Machine                         │
│                                                                     │
│  ┌──────────────┐         ┌──────────────────┐                     │
│  │  Claude Code  │ ──────▶ │   LiteLLM Proxy  │                     │
│  │    (CLI)      │  HTTP   │   (localhost:    │                     │
│  │              │         │      4000)        │                     │
│  └──────────────┘         └────────┬─────────┘                     │
│                                    │                                │
│                           Route & Transform                         │
│                                    │                                │
└────────────────────────────────────┼────────────────────────────────┘
                                     │
                                     ▼
                    ┌────────────────────────────────┐
                    │     NVIDIA NIM API Cloud       │
                    │                                │
                    │  ┌──────────┐ ┌──────────────┐ │
                    │  │  GLM-5   │ │ Qwen3.5-122B │ │
                    │  └──────────┘ └──────────────┘ │
                    │  ┌──────────┐ ┌──────────────┐ │
                    │  │MiniMax-M │ │ Nemotron-3   │ │
                    │  └──────────┘ └──────────────┘ │
                    └────────────────────────────────┘
```

### Request Flow

1. **Claude Code** sends requests to `http://localhost:4000` (Anthropic-compatible format)
2. **LiteLLM** receives the request, identifies the model alias (e.g., `claude-opus-4-6`)
3. **LiteLLM** maps the alias to the corresponding NVIDIA NIM model (e.g., `z-ai/glm5`)
4. **LiteLLM** forwards the request to NVIDIA's inference API with your NIM API key
5. **Response** flows back through the same path to Claude Code

---

## Features

| Feature | Description |
|---------|-------------|
| **Zero-Cost Inference** | Leverage NVIDIA's free NIM tier — no credit card required |
| **Multi-Model Support** | 4+ models pre-configured, easily extensible |
| **Instant Model Switching** | Change models mid-session with `/model` command |
| **Transparent Proxy** | Claude Code thinks it's talking to Anthropic |
| **Local Control** | Your API keys never leave your machine |
| **Hot Reloadable** | Add new models by editing `config.yaml` and restarting |
| **Health Monitoring** | Built-in health check endpoint at `/health` |
| **Request Logging** | Full visibility into API calls via proxy console output |
| **Cross-Session** | Multiple Claude Code windows share one proxy instance |

---

## Prerequisites

Before you begin, ensure you have the following installed:

| Requirement | Version | Purpose |
|-------------|---------|---------|
| **Windows** | 10 or 11 | Operating system |
| **Python** | 3.8+ | LiteLLM runtime |
| **pip** | Latest | Python package manager |
| **Claude Code CLI** | Latest | The coding agent interface |
| **NVIDIA NIM API Key** | Free | Inference access — get it at [build.nvidia.com](https://build.nvidia.com) |

### Verify Prerequisites

```powershell
# Check Python version
python --version

# Check pip
pip --version

# Check if LiteLLM is installed
litellm --version

# Verify Claude Code is accessible
claude --version
```

---

## Installation

### Step 1: Clone or Download

```powershell
# Clone the repository
git clone https://github.com/YOUR_USERNAME/claude-nim.git
cd claude-nim

# Or download the ZIP and extract to your preferred location
```

### Step 2: Install LiteLLM

```powershell
pip install litellm
```

### Step 3: Get Your NVIDIA NIM API Key

1. Visit [build.nvidia.com](https://build.nvidia.com)
2. Sign up or log in with your NVIDIA account
3. Navigate to your API keys section
4. Copy your API key

### Step 4: Configure Your API Key

Open `start-litellm.ps1` and replace the placeholder:

```powershell
# Line 11 in start-litellm.ps1
$env:NVIDIA_NIM_API_KEY = "nvapi-YOUR_ACTUAL_API_KEY_HERE"
```

> **⚠️ Security Warning:** Never commit your actual API key to version control. The repository includes `.gitignore` rules to prevent accidental key exposure.

### Step 5: Configure Claude Code Proxy Function

Add the `claude-nim` function to your PowerShell profile:

```powershell
# Open your profile
notepad $PROFILE

# Add this function:
function claude-nim {
    $env:ANTHROPIC_BASE_URL = "http://localhost:4000"
    $env:ANTHROPIC_API_KEY = "sk-litellm-local"
    $env:ANTHROPIC_MODEL = "claude-sonnet-4-6"
    claude
}

# Save and reload
. $PROFILE
```

---

## Quick Start

### Daily Workflow

**Window 1 — Start the Proxy:**
```powershell
cd "D:\CLAUDE CODE FREE"
.\start-litellm.ps1
```
Keep this window running in the background.

**Window 2 — Launch Claude Code:**
```powershell
claude-nim
```

That's it. You're now running Claude Code with NVIDIA NIM models.

### First Run Verification

```powershell
# Verify proxy is healthy
curl http://localhost:4000/health

# Expected response: {"status":"healthy"}
```

---

## Available Models

### Pre-Configured Models

| Model Alias | Backend Model | Provider | Best For | Context Window |
|-------------|---------------|----------|----------|----------------|
| `claude-opus-4-6` | `z-ai/glm5` | Z-AI | **Best overall** — complex reasoning, architecture | 128K |
| `claude-sonnet-4-6` | `minimaxai/minimax-m2.5` | MiniMax | **Fast & balanced** — daily coding, chat | 32K |
| `claude-haiku-4-5` | `qwen/qwen3.5-122b-a10b` | Qwen | **Strongest coding** — code generation, refactoring | 128K |
| `claude-sonnet-4-5` | `nvidia/nemotron-3-super-120b-a12b` | NVIDIA | **Reasoning** — math, logic, analysis | 128K |

### Model Selection Guide

```
Need the best answer?          → claude-opus-4-6   (GLM-5)
Working on code all day?       → claude-haiku-4-5  (Qwen3.5)
Want fast responses?           → claude-sonnet-4-6 (MiniMax)
Solving complex logic/math?    → claude-sonnet-4-5 (Nemotron-3)
```

---

## Configuration

### File Structure

```
D:\CLAUDE CODE FREE\
├── config.yaml              # Model routing configuration
├── start-litellm.ps1        # Proxy launcher script
├── QUICK-REFERENCE.txt      # Quick command reference
└── README.md                # This documentation
```

### config.yaml Explained

```yaml
model_list:
  - model_name: claude-opus-4-6          # What Claude Code sees
    litellm_params:
      model: nvidia_nim/z-ai/glm5        # What NVIDIA NIM receives
      api_key: os.environ/NVIDIA_NIM_API_KEY

litellm_settings:
  drop_params: true                      # Ignore unsupported params

general_settings:
  master_key: "sk-litellm-local"         # Local proxy auth key
```

### Adding a New Model

1. Edit `config.yaml`
2. Add a new entry under `model_list`:

```yaml
  - model_name: claude-my-model
    litellm_params:
      model: nvidia_nim/provider/model-name
      api_key: os.environ/NVIDIA_NIM_API_KEY
```

3. Restart the proxy:
   - Press `Ctrl+C` in the proxy window
   - Run `.\start-litellm.ps1` again

4. Use it in Claude Code:
   ```
   /model claude-my-model
   ```

### Changing the Default Model

```powershell
# Open your PowerShell profile
notepad $PROFILE

# Change this line:
$env:ANTHROPIC_MODEL = "claude-haiku-4-5"   # New default

# Reload
. $PROFILE
```

---

## Usage Guide

### Switching Models Mid-Session

Inside Claude Code, use the `/model` command:

```
/model claude-opus-4-6       # Switch to GLM-5
/model claude-haiku-4-5      # Switch to Qwen3.5
/model claude-sonnet-4-6     # Switch to MiniMax
/model claude-sonnet-4-5     # Switch to Nemotron-3
```

### Common Claude Code Commands

| Command | Description |
|---------|-------------|
| `/model <name>` | Switch to a different model |
| `/compact` | Compress conversation context |
| `/clear` | Clear conversation history |
| `/help` | Show available commands |
| `! <command>` | Run a shell command |
| `@<file>` | Reference a file in the conversation |

### Workflow Examples

#### Code Generation
```
/model claude-haiku-4-5
Create a FastAPI endpoint with JWT authentication
```

#### Architecture Review
```
/model claude-opus-4-6
Review this codebase structure and suggest improvements
```

#### Quick Questions
```
/model claude-sonnet-4-6
What's the difference between useEffect and useLayoutEffect?
```

---

## Model Comparison

### Performance Benchmarks (Approximate)

| Metric | GLM-5 | MiniMax-M2.5 | Qwen3.5-122B | Nemotron-3 |
|--------|-------|--------------|--------------|------------|
| **Coding** | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ |
| **Reasoning** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Speed** | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ |
| **Context** | 128K | 32K | 128K | 128K |
| **Code Quality** | High | Medium | Very High | High |
| **Best Use** | Architecture | Chat | Code Gen | Analysis |

### When to Use Which Model

- **GLM-5 (`claude-opus-4-6`)**: System design, complex refactoring, multi-file changes, architectural decisions
- **Qwen3.5 (`claude-haiku-4-5`)**: Writing new code, debugging, algorithm implementation, test generation
- **MiniMax-M2.5 (`claude-sonnet-4-6`)**: Quick answers, explanations, documentation writing, daily chat
- **Nemotron-3 (`claude-sonnet-4-5`)**: Mathematical problems, logic puzzles, data analysis, structured reasoning

---

## Troubleshooting

### Common Issues

#### `claude-nim: The term 'claude-nim' is not recognized`

**Cause:** PowerShell profile not loaded or function not defined.

**Fix:**
```powershell
# Reload profile
. $PROFILE

# Verify function exists
Get-Command claude-nim

# If still missing, add it to your profile
notepad $PROFILE
```

#### `Connection refused` / `Cannot connect to localhost:4000`

**Cause:** LiteLLM proxy is not running.

**Fix:**
```powershell
cd "D:\CLAUDE CODE FREE"
.\start-litellm.ps1
```

#### `config.yaml not found`

**Cause:** Running the script from the wrong directory.

**Fix:**
```powershell
# Navigate to the correct directory first
cd "D:\CLAUDE CODE FREE"
.\start-litellm.ps1
```

#### `Invalid API key` / `Authentication failed`

**Cause:** Your NVIDIA NIM API key is incorrect or expired.

**Fix:**
1. Open `start-litellm.ps1`
2. Verify your API key on line 11
3. Get a new key at [build.nvidia.com](https://build.nvidia.com) if needed

#### Rate Limit Errors

**Cause:** Free tier limits (~40 requests/minute) exceeded.

**Fix:**
- Wait 10-20 seconds between requests
- Use `/compact` to reduce context size
- Consider upgrading to NVIDIA's paid tier for higher limits

#### Model Not Found

**Cause:** Model name mismatch or model unavailable on NIM.

**Fix:**
1. Check exact model name in `config.yaml`
2. Verify model availability on [NVIDIA NIM catalog](https://build.nvidia.com/explore/discover)
3. Restart the proxy after any config changes

#### Slow Responses

**Cause:** Model inference latency or network issues.

**Fix:**
- Try a faster model (MiniMax-M2.5)
- Check your internet connection
- Use `/compact` to reduce payload size

---

## Advanced Configuration

### Custom Port

Change the default port from 4000 to something else:

```powershell
# In start-litellm.ps1, modify the last line:
litellm --config config.yaml --port 8080

# Update your PowerShell profile:
$env:ANTHROPIC_BASE_URL = "http://localhost:8080"
```

### Debug Mode

Enable verbose logging for troubleshooting:

```powershell
# In start-litellm.ps1:
litellm --config config.yaml --debug
```

### Multiple Configurations

Maintain separate configs for different use cases:

```powershell
# Development config
litellm --config config-dev.yaml

# Production config
litellm --config config-prod.yaml
```

### Environment Variable for API Key

Instead of hardcoding in the script, use a system environment variable:

```powershell
# Set permanently (run once as admin)
[System.Environment]::SetEnvironmentVariable("NVIDIA_NIM_API_KEY", "nvapi-your-key", "User")

# Then in start-litellm.ps1, remove the hardcoded line
# The os.environ/NVIDIA_NIM_API_KEY in config.yaml will still work
```

### CORS Configuration

If accessing the proxy from a browser-based tool:

```yaml
litellm_settings:
  drop_params: true
  set_verbose: true
  # Add CORS headers if needed
```

---

## Security Notes

### 🔒 Best Practices

1. **Never commit API keys** — Your `.gitignore` should exclude any file containing secrets
2. **Use environment variables** — Prefer system env vars over hardcoded keys
3. **Rotate keys periodically** — Regenerate your NIM API key every 90 days
4. **Local-only proxy** — The proxy binds to `localhost` by default, preventing external access
5. **Master key** — Change the `master_key` in `config.yaml` if exposing the proxy beyond localhost

### What Data Is Sent Where

| Component | Data Sent To | Data Stored Locally |
|-----------|-------------|---------------------|
| Claude Code | LiteLLM (localhost) | Conversation history |
| LiteLLM | NVIDIA NIM API | None (stateless proxy) |
| NVIDIA NIM | NVIDIA Cloud | API request/response |

> **Note:** Your code and prompts are sent to NVIDIA's inference servers. Do not use this setup with proprietary or sensitive code if your organization has data residency requirements.

---

## Performance Tips

### Optimize Response Times

1. **Use `/compact` regularly** — Reduces context window size
2. **Choose the right model** — MiniMax for speed, GLM-5 for quality
3. **Keep conversations focused** — Start new sessions for unrelated tasks
4. **Monitor rate limits** — Stay under 40 req/min for free tier

### Reduce Token Usage

1. **Be specific in prompts** — Vague requests waste tokens
2. **Reference files directly** — Use `@filename` instead of pasting code
3. **Use `/compact` before long tasks** — Clears accumulated context
4. **Set `drop_params: true`** — Already configured, prevents rejected params

### Proxy Performance

1. **Keep proxy window visible** — Monitor for errors in real-time
2. **One proxy, multiple sessions** — Share a single proxy across Claude Code windows
3. **Restart periodically** — Clear any accumulated state issues

---

## Contributing

Contributions are welcome! Here's how you can help:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Guidelines

- Follow existing code style and conventions
- Update documentation for any configuration changes
- Test your changes with the proxy running
- Keep commits atomic and well-described

---

## Changelog

### v1.0.0 — April 1, 2026

- Initial release
- 4 models pre-configured (GLM-5, MiniMax-M2.5, Qwen3.5-122B, Nemotron-3)
- PowerShell proxy launcher script
- Claude Code integration via profile function
- Health check endpoint
- Quick reference documentation

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

- **[LiteLLM](https://docs.litellm.ai)** — The brilliant proxy that makes this possible
- **[NVIDIA NIM](https://build.nvidia.com)** — Free inference hosting for open models
- **[Claude Code](https://claude.ai/code)** — The coding agent interface
- **[Z-AI](https://github.com/THUDM/GLM-4)** — GLM-5 model
- **[Qwen](https://github.com/QwenLM/Qwen)** — Qwen3.5 model
- **[MiniMax](https://www.minimax.io)** — MiniMax-M2.5 model
- **[NVIDIA](https://www.nvidia.com)** — Nemotron-3 model

---

<div align="center">

**Made with ❤️ by [Shivam](https://github.com/YOUR_USERNAME)**

[⭐ Star this repo](https://github.com/YOUR_USERNAME/claude-nim) · [🐛 Report Bug](https://github.com/YOUR_USERNAME/claude-nim/issues) · [💡 Request Feature](https://github.com/YOUR_USERNAME/claude-nim/issues)

</div>