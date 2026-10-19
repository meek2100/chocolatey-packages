$ErrorActionPreference = 'Stop'
$checksum = 'ddf186dd33a6d192e427730defd51e6b9525c72f2ec09097a60bbcfc05546614'
$url = 'https://download.airsquirrels.com/Reflector4/Windows/Reflector-4.1.3-32.msi'
$checksum64 = '59c657bcb9aabfcfca21b67405f91f4480b78476e9283988124f8d6acca4d986'
$url64 = 'https://download.airsquirrels.com/Reflector4/Windows/Reflector-4.1.3-64.msi'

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
