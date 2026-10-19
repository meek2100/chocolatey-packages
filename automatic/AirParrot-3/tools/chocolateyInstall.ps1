$ErrorActionPreference = 'Stop'
$checksum = '0f75a7e1702e889df479fd7cb069423808a0f80a68f3d81a948d38368e9730f4'
$url = 'https://download.airsquirrels.com/AirParrot3/Windows/AirParrot-3.1.11-32.msi'
$checksum64 = '268dece0de90ecae9402ba2ddccd0b1a95365d64b9ff90b3270b76c999fb7c24'
$url64 = 'https://download.airsquirrels.com/AirParrot3/Windows/AirParrot-3.1.11-64.msi'

$packageArgs = @{
  packageName    = 'AirParrot-3'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = $url
  url64bit       = $url64
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'AirParrot 3*'
  checksum       = $checksum
  checksumType   = 'sha256'
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

Install-ChocolateyPackage @packageArgs
