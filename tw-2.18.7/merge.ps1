# 台服 2.18.7 split APK 合并（PowerShell）
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
function Join-Parts($dir, $out) {
  $parts = Get-ChildItem $dir -Filter "*.part-*" | Sort-Object Name
  $fs = New-Object System.IO.FileStream($out, [System.IO.FileMode]::Create)
  foreach ($p in $parts) { $b = [System.IO.File]::ReadAllBytes($p.FullName); $fs.Write($b, 0, $b.Length) }
  $fs.Close()
}
Join-Parts "$root\parts\main"   "$root\main.apk"
Join-Parts "$root\parts\config" "$root\config.arm64_v8a.apk"
Get-FileHash "$root\main.apk", "$root\config.arm64_v8a.apk" -Algorithm SHA256 | Format-List
