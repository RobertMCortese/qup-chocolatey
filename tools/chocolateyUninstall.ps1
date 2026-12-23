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

  # An NSIS uninstaller run with /S copies itself to %TEMP% and returns at once; the removal goes on after.
  # Wait until its uninstall key is gone, so Chocolatey's own auto-uninstaller (which runs after this
  # script) finds nothing left and doesn't stop to ask "Proceed?".
  for ($i = 0; $i -lt 60; $i++) {
    if (-not (Get-UninstallRegistryKey -SoftwareName $softwareName)) { break }
    Start-Sleep -Seconds 1
  }
  if (Get-UninstallRegistryKey -SoftwareName $softwareName) {
    Write-Warning "The uninstaller is still running or didn't finish; check Apps & features for QUP Karaoke Engine."
  }
} elseif ($keys.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means, or it was installed for a different user account."
} else {
  Write-Warning "$($keys.Count) matches found for '$softwareName'; nothing was uninstalled to be safe. Matches:"
  $keys | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
