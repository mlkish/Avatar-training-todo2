$ErrorActionPreference = 'Stop'
$env:TEMP = 'D:\FlutterWork\temp'
$env:TMP = $env:TEMP
$env:GRADLE_USER_HOME = 'D:\FlutterWork\gradle'
$env:PUB_CACHE = 'D:\FlutterWork\pub-cache'
Set-Location -LiteralPath $PSScriptRoot
$adb = Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'
if (!(Test-Path -LiteralPath $adb)) { throw "ADB not found: $adb" }

function Find-ReadyPixelNine {
  foreach ($line in (& $adb devices)) {
    if ($line -match '^(emulator-[0-9]+)\s+device\s*$') {
      $deviceId = $Matches[1]
      $name = (& $adb -s $deviceId shell getprop ro.boot.qemu.avd_name).Trim()
      if ($name -ne 'Pixel_9') { continue }
      $boot = (& $adb -s $deviceId shell getprop sys.boot_completed).Trim()
      if ($boot -ne '1') { continue }
      $packageService = (& $adb -s $deviceId shell cmd package path android 2>$null | Out-String).Trim()
      if ($packageService.StartsWith('package:')) { return $deviceId }
    }
  }
  return $null
}

$device = Find-ReadyPixelNine
if (!$device) {
  $pixelNineProcess = Get-CimInstance Win32_Process |
    Where-Object { $_.Name -eq 'emulator.exe' -and $_.CommandLine -match '-avd\s+Pixel_9(?:\s|$)' } |
    Select-Object -First 1

  if ($pixelNineProcess) {
    for ($attempt = 0; $attempt -lt 30 -and !$device; $attempt++) {
      Start-Sleep -Seconds 1
      $device = Find-ReadyPixelNine
    }
    if (!$device) {
      throw 'Pixel 9 has not started Android system services. Stop it in Android Studio Device Manager, then start Pixel_9 again. A cold boot is configured and keeps its app data.'
    }
  } else {
    & flutter emulators --launch Pixel_9
    for ($attempt = 0; $attempt -lt 180 -and !$device; $attempt++) {
      Start-Sleep -Seconds 1
      $device = Find-ReadyPixelNine
    }
  }
}
if (!$device) {
  throw 'Pixel 9 did not finish booting. Check its status in Android Studio Device Manager.'
}
& flutter run -d $device
exit $LASTEXITCODE
