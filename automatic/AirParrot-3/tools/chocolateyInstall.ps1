$ErrorActionPreference = 'Stop'
$checksum = 'd903889efed485be05c3222efe968c57fe12d2a6719a60580fc79ffa9c53ecf7'
$url = 'https://download.airsquirrels.com/AirParrot3/Windows/AirParrot-3.1.12-32.msi'
$checksum64 = 'e3890abf9288b886b58c45b0c1d9526007986833ea776a398517efc9a22a1b61'
$url64 = 'https://download.airsquirrels.com/AirParrot3/Windows/AirParrot-3.1.12-64.msi'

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
