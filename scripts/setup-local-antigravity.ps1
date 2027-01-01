<#
.SYNOPSIS
    Configures local Antigravity IDE global MCP servers and checks prerequisites on Windows.
.DESCRIPTION
    Idempotently updates %USERPROFILE%\.gemini\config\mcp_config.json with Chrome DevTools MCP
    and checks local CLI tools (git, gh, node, python, gcloud, agy) for RunawayAgents.
#>

$ErrorActionPreference = "Stop"

Write-Host "=== Antigravity Local Windows IDE Setup ===" -ForegroundColor Cyan

# 1. Ensure ~/.gemini/config directory exists
$GeminiConfigDir = Join-Path $env:USERPROFILE ".gemini\config"
if (-not (Test-Path $GeminiConfigDir)) {
    New-Item -ItemType Directory -Path $GeminiConfigDir -Force | Out-Null
    Write-Host "[+] Created $GeminiConfigDir" -ForegroundColor Green
} else {
    Write-Host "[=] Config directory exists: $GeminiConfigDir" -ForegroundColor DarkGray
}

# 2. Idempotently configure mcp_config.json
$McpConfigPath = Join-Path $GeminiConfigDir "mcp_config.json"
if (Test-Path $McpConfigPath) {
    $raw = Get-Content -Path $McpConfigPath -Raw
    if ([string]::IsNullOrWhiteSpace($raw)) {
        $config = @{ mcpServers = @{} }
    } else {
        $config = $raw | ConvertFrom-Json -AsHashtable
        if (-not $config.ContainsKey("mcpServers") -or $null -eq $config["mcpServers"]) {
            $config["mcpServers"] = @{}
        }
    }
} else {
    $config = @{ mcpServers = @{} }
}

if (-not $config["mcpServers"].ContainsKey("chrome-devtools")) {
    $config["mcpServers"]["chrome-devtools"] = @{
        command = "cmd"
        args    = @("/c", "npx", "-y", "chrome-devtools-mcp@latest")
    }
    $config | ConvertTo-Json -Depth 10 | Set-Content -Path $McpConfigPath -Encoding UTF8
    Write-Host "[+] Added chrome-devtools MCP server to $McpConfigPath" -ForegroundColor Green
} else {
    Write-Host "[=] chrome-devtools MCP server already configured in $McpConfigPath" -ForegroundColor DarkGray
}

# 3. Check local CLI prerequisites
Write-Host "`n--- Checking Local CLI Tools ---" -ForegroundColor Cyan
$tools = @("git", "gh", "node", "npx", "python", "gcloud", "agy")
foreach ($tool in $tools) {
    $cmd = Get-Command $tool -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Host "[OK] $tool -> $($cmd.Source)" -ForegroundColor Green
    } else {
        Write-Host "[MISSING] $tool (not found on PATH)" -ForegroundColor Yellow
    }
}

# 4. Next steps in Antigravity IDE
Write-Host "`n--- Next Steps in Antigravity IDE ---" -ForegroundColor Cyan
Write-Host "1. Sign in to Antigravity IDE using your personal Google Account (thejonathontaylor@gmail.com)."
Write-Host "2. Open this repository folder in Antigravity IDE (GEMINI.md and .agents/ load automatically)."
Write-Host "3. Open Plugins (or '...' -> MCP Servers in the side panel) and enable/authenticate:"
Write-Host "   - GitHub, Google Cloud, Firebase"
Write-Host "   - Google Workspace (Drive, Docs, Sheets, Gmail, Calendar)"
Write-Host "   - Superpowers & Google Antigravity SDK"
Write-Host "   - Chrome DevTools MCP (now configured in mcp_config.json)"
Write-Host "`nDone!" -ForegroundColor Green
