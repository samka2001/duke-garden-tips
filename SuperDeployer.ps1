param(
    [string]$LocalFolder = "dist",
    [string]$RemoteUser = "dukeg3099",
    [string]$RemoteHost = "109.105.59.99",
    [string]$RemotePath = "/home/dukegardentips.com/public_html"
)

Clear-Host
Write-Host "Deploying site..." -ForegroundColor Cyan

$targetHost = $RemoteHost
$targetUser = $RemoteUser
$targetPath = $RemotePath

Write-Host "Step 1: Building project..." -ForegroundColor Yellow
npm run build

Write-Host "Step 2: Preparing folder and uploading..." -ForegroundColor Yellow
ssh "$targetUser@$targetHost" "mkdir -p $targetPath"
$fullRemote = "$($targetUser)@$($targetHost):$targetPath"
scp -r "$LocalFolder\*" $fullRemote

Write-Host "Step 3: Fixing permissions..." -ForegroundColor Yellow
ssh "$targetUser@$targetHost" "chmod -R 755 $targetPath"

Write-Host "Done!" -ForegroundColor Green
