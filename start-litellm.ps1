# ============================================
# LiteLLM Proxy Launcher for Claude-NIM
# ============================================
# Run this script before using claude-nim
# Keep this window open while working

Write-Host "Starting LiteLLM Proxy for Claude-NIM..." -ForegroundColor Cyan
Write-Host ""

# Set your NVIDIA NIM API Key here
$env:NVIDIA_NIM_API_KEY = "your_nim_api_key_here"  # Replace with your actual NIM API key

# Verify config.yaml exists
if (-not (Test-Path ".\config.yaml")) {
    Write-Host "ERROR: config.yaml not found!" -ForegroundColor Red
    Write-Host "Make sure you're in: D:\CLAUDE CODE FREE" -ForegroundColor Yellow
    exit 1
}

Write-Host "Config found: config.yaml" -ForegroundColor Green
Write-Host "API Key: $($env:NVIDIA_NIM_API_KEY.Substring(0,10))..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Proxy will run on: http://localhost:4000" -ForegroundColor Magenta
Write-Host "Keep this window open!" -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop" -ForegroundColor Yellow
Write-Host ""
Write-Host "=============================================" -ForegroundColor Gray
Write-Host ""

# Start LiteLLM proxy
litellm --config config.yaml
