# One-line setup for Windows PowerShell. Run inside your project folder:
#   irm https://raw.githubusercontent.com/shr1-live/repo-guidelines/develop/setup.ps1 | iex
# Needs Git for Windows (it ships bash). This just runs setup.sh with Git Bash.
$ErrorActionPreference = "Stop"
$bash = (Get-Command bash -ErrorAction SilentlyContinue).Source
if (-not $bash) { $bash = "C:\Program Files\Git\bin\bash.exe" }
if (-not (Test-Path $bash)) { throw "Git Bash not found. Install Git for Windows first." }
$url = "https://raw.githubusercontent.com/shr1-live/repo-guidelines/develop/setup.sh"
& $bash -c "curl -fsSL $url | bash"
