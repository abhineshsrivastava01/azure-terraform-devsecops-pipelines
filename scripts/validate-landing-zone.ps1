param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("dev", "uat", "prod")]
    [string]$Environment
)

Write-Host "=== Azure Landing Zone Pre-Flight Validation ($Environment) ===" -ForegroundColor Cyan

# Check required CLI tools
foreach ($tool in @("terraform", "az")) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        Write-Warning "$tool is not installed or not in PATH."
    } else {
        Write-Host "[OK] $tool detected" -ForegroundColor Green
    }
}

Write-Host "Validation complete for environment: $Environment" -ForegroundColor Cyan
