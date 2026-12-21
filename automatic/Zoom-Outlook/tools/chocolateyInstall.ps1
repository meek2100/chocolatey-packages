$ErrorActionPreference = 'Stop'
 
$checksum = 'c9398eb1331fac47983894d0f18df1ad76e145879e152d49667fd069b446a46b'
$url = 'https://zoom.us/client/7.3.0.1296/ZoomOutlookPluginSetup.msi'

$packageArgs = @{
  packageName    = 'Zoom-Outlook'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = $url
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'Zoom Outlook*'
  checksum       = $checksum
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
