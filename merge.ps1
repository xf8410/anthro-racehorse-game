# 赛马拟人游戏 客户端分包 → 还原成两个 apk（Windows / PowerShell）
# 用法：在解压后的目录里  powershell -ExecutionPolicy Bypass -File merge.ps1
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

Write-Host "[1/3] 拼接 main.apk ..."
$main = Get-ChildItem "parts\main\main.apk.part-*" | Sort-Object Name
$out = [IO.File]::Create("$PWD\main.apk")
foreach ($p in $main) {
  $fs = [IO.File]::OpenRead($p.FullName); $fs.CopyTo($out); $fs.Close()
}
$out.Close()

Write-Host "[2/3] 拼接 config.arm64_v8a.apk ..."
$cfg = Get-ChildItem "parts\config\config.arm64_v8a.apk.part-*" | Sort-Object Name
$out = [IO.File]::Create("$PWD\config.arm64_v8a.apk")
foreach ($p in $cfg) {
  $fs = [IO.File]::OpenRead($p.FullName); $fs.CopyTo($out); $fs.Close()
}
$out.Close()

Write-Host "[3/3] 校验 sha256 ..."
Get-FileHash main.apk -Algorithm SHA256 | Format-List
Get-FileHash config.arm64_v8a.apk -Algorithm SHA256 | Format-List

Write-Host ""
Write-Host "期望值："
Write-Host "  main.apk               62C9206C6D02B624B9BBC0B4D8F9CFE62A54DE2B7B066062C4DB2B2F325D53CA"
Write-Host "  config.arm64_v8a.apk   365755F62821A1DCC99A8BBED6230ED2ECCAE0B27F9AE579654E7079080F838D"
Write-Host ""
Write-Host "安装（split APK 必须两个一起装）："
Write-Host "  adb install-multiple -r main.apk config.arm64_v8a.apk"
