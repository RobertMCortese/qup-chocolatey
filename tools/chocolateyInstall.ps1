$ErrorActionPreference = 'Stop'

# The installer is downloaded, never embedded. Per release: url64bit + checksum64 from
# https://qupkaraoke.com/releases/QUPKaraokeEngine-X.Y.Z-SHA256SUMS.txt
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://qupkaraoke.com/releases/QUPKaraokeEngine-2.44.0-windows-setup.exe'
  checksum64     = '92c9b9f4e0043c4e36a57c772af6d2027c91d92c2e7672b5db74a84008ebc2e8'
  checksumType64 = 'sha256'
  softwareName   = 'QUP Karaoke Engine*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
