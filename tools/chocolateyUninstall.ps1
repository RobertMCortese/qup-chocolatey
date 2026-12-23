$ErrorActionPreference = 'Stop'

# The NSIS installer is per-user: its key is HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\QUPKaraokeEngine.
# Get-UninstallRegistryKey searches HKLM (both views) and HKCU, so the key is found when choco runs elevated
# under the same account that installed it.
$softwareName = 'QUP Karaoke Engine*'
[array]$keys = Get-UninstallRegistryKey -SoftwareName $softwareName

if ($keys.Count -eq 1) {
  $key = $keys[0]
  $file = $key.UninstallString -replace '^\s*"([^"]+)".*$', '$1'
  if ($file -eq $key.UninstallString) { $file = ($key.UninstallString -split ' /')[0].Trim() }

  $packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'exe'
    file           = $file
    silentArgs     = '/S'
    validExitCodes = @(0)
  }
  Uninstall-ChocolateyPackage @packageArgs
} elseif ($keys.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means, or it was installed for a different user account."
} else {
  Write-Warning "$($keys.Count) matches found for '$softwareName'; nothing was uninstalled to be safe. Matches:"
  $keys | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
