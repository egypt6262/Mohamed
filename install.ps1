# —«»ÿ «· Õ„Ì· «·„»«‘— ·„·› CC.exe „‰ ≈’œ«— v.1
$InstallerUrl = "https://github.com"
$TempFile = "$env:TEMP\CC.exe"

#  ›⁄Ì· »—Ê ÊﬂÊ· TLS 1.2 ·÷„«‰ «· Õ„Ì· »œÊ‰ √Œÿ«¡
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host "Downloading CC.exe..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $InstallerUrl -OutFile $TempFile -UseBasicParsing

Write-Host "Installing CC.exe silently..." -ForegroundColor Cyan
# «· À»Ì  «·’«„  ·Õ“„… NSIS
Start-Process -FilePath $TempFile -ArgumentList "/S" -Wait

# Õ–› «·„·› «·„ƒﬁ  »⁄œ «‰ Â«¡ «· À»Ì 
Remove-Item -Path $TempFile -Force
Write-Host "Installation completed successfully!" -ForegroundColor Green
