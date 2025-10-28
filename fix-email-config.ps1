# PowerShell script to fix email configuration
# This script updates the .env file to use Gmail SMTP instead of console backend

$envFile = ".env"

if (Test-Path $envFile) {
    Write-Host "📝 Updating email configuration..." -ForegroundColor Yellow
    
    # Read the file
    $content = Get-Content $envFile
    
    # Replace console backend with SMTP backend
    $content = $content -replace 'EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend', 'EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend'
    
    # Write back to file
    $content | Set-Content $envFile
    
    Write-Host "✅ Email configuration updated!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📧 Email will now be sent via Gmail SMTP" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "🔍 Current email settings:" -ForegroundColor Yellow
    Get-Content $envFile | Select-String -Pattern "EMAIL_"
    Write-Host ""
    Write-Host "🔄 Please restart your Django server to apply changes" -ForegroundColor Yellow
    
} else {
    Write-Host "❌ .env file not found!" -ForegroundColor Red
    Write-Host "Please run this script from the backend directory" -ForegroundColor Yellow
}

