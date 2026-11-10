$ErrorActionPreference = 'Stop'
$checksum = '581910cb9a74cfae9c62f3bebd76f67d5a30f0ba5881f7ef48c689647a88b9a3'
$url = 'https://download.airsquirrels.com/Reflector4/Windows/Reflector-4.1.4-32.msi'
$checksum64 = '023ee22b85355d75af6a1fdbc5114c5939674f396d0bde4241d9cde3d80fb1ab'
$url64 = 'https://download.airsquirrels.com/Reflector4/Windows/Reflector-4.1.4-64.msi'

$packageArgs = @{
  packageName    = 'Reflector-4'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = $url
  url64bit       = $url64
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'Reflector 4*'
  checksum       = $checksum
  checksumType   = 'sha256'
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

Install-ChocolateyPackage @packageArgs
