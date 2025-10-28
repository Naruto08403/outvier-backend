# Fix .env file for proper email configuration
Write-Host "🔧 Fixing .env file..." -ForegroundColor Yellow

$envFile = ".env"
$backupFile = ".env.backup"

# Create backup
if (Test-Path $envFile) {
    Copy-Item $envFile $backupFile -Force
    Write-Host "✅ Backup created: $backupFile" -ForegroundColor Green
}

# Read current file
$content = Get-Content $envFile -Raw

# Fix EMAIL_BACKEND line - remove any incorrect format
$content = $content -replace 'EMAIL_BACKEND=[^\r\n]+', 'EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend'

# Remove quotes from EMAIL_HOST_PASSWORD if present
$content = $content -replace 'EMAIL_HOST_PASSWORD="([^"]+)"', 'EMAIL_HOST_PASSWORD=$1'

# Write fixed content
$content | Set-Content $envFile

Write-Host ""
Write-Host "✅ .env file fixed!" -ForegroundColor Green
Write-Host ""
Write-Host "📧 Current email settings:" -ForegroundColor Cyan
Get-Content $envFile | Select-String -Pattern "EMAIL_" | ForEach-Object { Write-Host $_ }
Write-Host ""
Write-Host "🔄 Please restart your Django server" -ForegroundColor Yellow
Write-Host ""
Write-Host "To restart:" -ForegroundColor Yellow
Write-Host "  1. Stop server (Ctrl+C)" -ForegroundColor White
Write-Host "  2. Run: python manage.py runserver" -ForegroundColor White

