<# : cmd part (for PowerShell this line opens a comment)
@echo off
cd /d "%~dp0"
set "OC_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((Get-Content -LiteralPath '%~f0' -Encoding UTF8) -join [char]10)"
exit /b
#>
# One-click join + check + unpack + run of Nostalgia_Restore r1224 (Windows PowerShell 5.1). Based on OneClick_SplitJoin_Template_v1.68.1.
$ErrorActionPreference = 'Stop'
function T([string]$s) { return [regex]::Unescape($s) }
function Pause1 { Write-Host ''; Write-Host (T '\u6309\u4efb\u610f\u952e\u5173\u95ed\u2026\u2026'); if (-not $env:OC_NOPAUSE) { [void][System.Console]::ReadKey($true) } }
$dir = $env:OC_DIR.TrimEnd('\')
$name = 'Nostalgia_Restore_r1224.zip'
$total = 123064726
$hash = '992BC2A4F474495743AF0CB1BFCD4AA91B886752ACB346DF96EF9B18272F7D01'
$parts = @(
    @('Nostalgia_Restore_r1224.zip.part01of07', 19922944, 'FD339AC0662C469AE11CCF77E5E4E7A48E5705772367CDC73F63C7C70C81D300'),
    @('Nostalgia_Restore_r1224.zip.part02of07', 19922944, 'CD8CD983FECE78561C0B978F45FF09A41E4A1C2263EAA496F4DA190B63E3FF9A'),
    @('Nostalgia_Restore_r1224.zip.part03of07', 19922944, '5A8B82F3077D81ECE4F15C27D1A64F88A4D2FB08E85E89617E3334D05ACB3B46'),
    @('Nostalgia_Restore_r1224.zip.part04of07', 19922944, '23BB51535A25209BA8517F829C4A7C29F0E00BB7B5B34254651F92926E250CD1'),
    @('Nostalgia_Restore_r1224.zip.part05of07', 19922944, 'F8C23A325C9963116AED3E7CA5522A7BA42FDA26D69C634B210ABAF4AF59DA80'),
    @('Nostalgia_Restore_r1224.zip.part06of07', 19922944, '24481903F5BBB39A78327009B358B660A047FCB60BCFCC601D89B417A3637333'),
    @('Nostalgia_Restore_r1224.zip.part07of07', 3527062, '16AEBBB417DC922488346C932B43ECD3B649DC2B41DE31A12DB08F017345B139')
)
Write-Host (T '=== Nostalgia_EM3 \u56de\u5230 12 \u6708 18 \u65e5\u57fa\u7ebf r1224 ===')
Write-Host (T '1. \u5148\u5173\u6389\u6e38\u620f\u3002\u5168\u90e8\u5206\u5377\u548c\u8fd9\u4e2a cmd \u653e\u5728\u540c\u4e00\u4e2a\u6587\u4ef6\u5939\u3002')
Write-Host (T '2. \u5b83\u4f1a\u62fc\u597d\u3001\u6838\u5bf9\u3001\u89e3\u538b\uff0c\u7136\u540e\u6e05\u6389 12 \u6708 18 \u65e5\u4ee5\u540e\u7684\u4e1c\u897f\uff0c\u91cd\u88c5 1.70.35 + 1.70.37\uff0c\u53ea\u52a0 90 \u5206\u4ee5\u4e0a\u7684\u5355\u4f4d\u3002')
Write-Host (T '3. \u62ff\u51fa\u6765\u7684\u4e1c\u897f\u653e\u5728\u6a21\u7ec4\u7684 _omc\u005cquarantine_r1224\uff0c\u60f3\u9000\u56de\u53cc\u51fb Nostalgia_Restore_r1224\u005c2_Undo.cmd\u3002')
if (Get-Process -Name 'Em4' -ErrorAction SilentlyContinue) { Write-Host (T '\u6e38\u620f\u6b63\u5f00\u7740\uff0c\u8bf7\u5148\u9000\u51fa\u6e38\u620f\uff0c\u518d\u53cc\u51fb\u4e00\u6b21\u3002'); Pause1; exit 1 }
$bad = @()
foreach ($p in $parts) {
    $f = Join-Path $dir $p[0]
    if (-not (Test-Path -LiteralPath $f)) { $bad += ((T '\u7f3a\u8fd9\u4e00\u4efd\uff1a') + $p[0]); continue }
    if ((Get-Item -LiteralPath $f).Length -ne $p[1] -or (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash -ne $p[2]) { $bad += ((T '\u8fd9\u4e00\u4efd\u574f\u4e86\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d\uff1a') + $p[0]) }
}
if ($bad.Count -gt 0) { foreach ($b in $bad) { Write-Host ('   ' + $b) }; Pause1; exit 1 }
Write-Host (T '\u5206\u5377\u68c0\u67e5\u901a\u8fc7 \u221a')
$tmp = Join-Path $dir 'Nostalgia_Restore_r1224_join.tmp'
$w = [System.IO.File]::Create($tmp)
try { foreach ($p in $parts) { $r = [System.IO.File]::OpenRead((Join-Path $dir $p[0])); try { $r.CopyTo($w) } finally { $r.Close() } } } finally { $w.Close() }
if ((Get-Item -LiteralPath $tmp).Length -ne $total -or (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash -ne $hash) { Remove-Item -LiteralPath $tmp -Force; Write-Host (T '\u62fc\u8d77\u6765\u4e0d\u5bf9\uff0c\u8bf7\u628a\u5206\u5377\u5220\u6389\u91cd\u65b0\u4e0b\u8f7d\u3002'); Pause1; exit 1 }
$pk = Join-Path $dir 'Nostalgia_Restore_r1224'
if (Test-Path -LiteralPath $pk) { Remove-Item -LiteralPath $pk -Recurse -Force }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::ExtractToDirectory($tmp, $dir)
Remove-Item -LiteralPath $tmp -Force
# every unpacked file against PACKAGE.sha256
$nbad = 0
foreach ($l in [System.IO.File]::ReadAllLines((Join-Path $pk 'PACKAGE.sha256'))) {
    if ($l.Length -lt 67) { continue }
    $f = Join-Path $pk $l.Substring(66)
    if (-not (Test-Path -LiteralPath $f) -or (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLower() -ne $l.Substring(0, 64)) { $nbad++; Write-Host ('   ' + $l.Substring(66)) }
}
if ($nbad -gt 0) { Write-Host (T '\u89e3\u538b\u540e\u7684\u6587\u4ef6\u4e0d\u5bf9\uff0c\u8bf7\u91cd\u65b0\u4e0b\u8f7d\u3002'); Pause1; exit 1 }
Write-Host (T '\u89e3\u538b\u548c\u9010\u4e2a\u6587\u4ef6\u6838\u5bf9\u901a\u8fc7 \u221a')
$ps = (Get-Process -Id $PID).Path
$al = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', (Join-Path $pk 'Nostalgia_Restore.ps1'), '-CleanLegacy', '-Strict', '-VerifyTwice', '-NoPause')
if ($env:OC_MODDIR) { $al += @('-ModDir', ('"' + $env:OC_MODDIR + '"')) }
$pr = Start-Process -FilePath $ps -ArgumentList $al -Wait -NoNewWindow -PassThru
Write-Host ''
if ($pr.ExitCode -eq 0) { Write-Host (T '\u5168\u90e8\u5b8c\u6210\uff0c\u53ef\u4ee5\u8fdb\u6e38\u620f\u3002\u65e5\u5fd7\u5728 Nostalgia_Restore_r1224\u005cNostalgia_Restore_log.txt\u3002') } else { Write-Host (T '\u6ca1\u6709\u5168\u90e8\u5b8c\u6210\uff0c\u8bf7\u628a Nostalgia_Restore_r1224\u005cNostalgia_Restore_log.txt \u53d1\u7ed9 Claude\u3002') }
Pause1
