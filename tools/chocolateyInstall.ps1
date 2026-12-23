$ErrorActionPreference = 'Stop'

# The installer is downloaded, never embedded. Per release: url64bit + checksum64 from
# https://qupkaraoke.com/releases/QUPKaraokeEngine-X.Y.Z-SHA256SUMS.txt
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://qupkaraoke.com/releases/QUPKaraokeEngine-2.43.2-windows-setup.exe'
  checksum64     = '0f583b4b793ad26aa183a07c1da89daa7240d078e3fddc324e4a5f58352acb4f'
  checksumType64 = 'sha256'
  softwareName   = 'QUP Karaoke Engine*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
