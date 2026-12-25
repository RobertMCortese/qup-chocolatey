$ErrorActionPreference = 'Stop'

# The installer is downloaded, never embedded. Per release: url64bit + checksum64 from
# https://qupkaraoke.com/releases/QUPKaraokeEngine-X.Y.Z-SHA256SUMS.txt
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://qupkaraoke.com/releases/QUPKaraokeEngine-2.44.1-windows-setup.exe'
  checksum64     = '96be512fb375c0fff4058640e46f7bcf39b2d696b18c2fd163eab261a53de701'
  checksumType64 = 'sha256'
  softwareName   = 'QUP Karaoke Engine*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
