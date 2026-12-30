param(
    [Parameter(Mandatory = $true)]
    [string]$BaseApk,
    [Parameter(Mandatory = $true)]
    [string]$Keystore,
    [string]$KeyAlias = "modkey",
    [string]$StorePass = "android",
    [string]$KeyPass = "android",
    [string]$OutApk = ".\build\Ngoc Rong Offline_mod.apk",
    [string]$Javac = "javac",
    [Parameter(Mandatory = $true)]
    [string]$AndroidJar,
    [Parameter(Mandatory = $true)]
    [string]$BuildTools,
    [switch]$AssembleSmali
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$BuildDir = Join-Path $RepoRoot "build"
$ModClasses = Join-Path $BuildDir "mod_classes"
$Dex22Out = Join-Path $BuildDir "dex22_out"
$UnsignedApk = Join-Path $BuildDir "unsigned.apk"
$AlignedApk = Join-Path $BuildDir "aligned.apk"

New-Item -ItemType Directory -Force -Path $BuildDir | Out-Null

if ($AssembleSmali) {
    $smaliJar = Join-Path $RepoRoot "tools\smali-2.5.2.jar"
    $c21Out = Join-Path $RepoRoot "patched_dex\classes21_patched.dex"
    Write-Host "Assembling smali_c21 -> $c21Out ..."
    java -jar $smaliJar assemble (Join-Path $RepoRoot "smali_c21") -o $c21Out
    if ($LASTEXITCODE -ne 0) { throw "smali assemble failed ($LASTEXITCODE)" }
}

if (Test-Path $ModClasses) { Remove-Item -Recurse -Force $ModClasses }
New-Item -ItemType Directory -Force -Path $ModClasses | Out-Null

python (Join-Path $PSScriptRoot "check_bindings.py")
if ($LASTEXITCODE -ne 0) { throw "check_bindings.py failed ($LASTEXITCODE)" }

$srcFiles = Get-ChildItem -Path (Join-Path $RepoRoot "mod_src") -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
Write-Host "Compiling $($srcFiles.Count) Java files..."
& $Javac --release 8 -encoding UTF-8 -cp $AndroidJar -d $ModClasses $srcFiles
if ($LASTEXITCODE -ne 0) { throw "javac failed ($LASTEXITCODE)" }

$allCls = Get-ChildItem -Path $ModClasses -Recurse -Filter "*.class" | Sort-Object FullName
$realCls = $allCls | Where-Object {
    $rel = $_.FullName.Substring($ModClasses.Length + 1)
    $rel.StartsWith("mod\") -or $_.Name -match "^(TextBox|FpsCounter|SettingsActivity)(\$.+)?\.class$"
} | ForEach-Object { $_.FullName }

Write-Host "Real classes for classes22.dex: $($realCls.Count)"
if ($realCls.Count -ne 66) {
    throw "Expected exactly 66 real classes (excluding stubs), got $($realCls.Count)."
}

if (Test-Path $Dex22Out) { Remove-Item -Recurse -Force $Dex22Out }
New-Item -ItemType Directory -Force -Path $Dex22Out | Out-Null

& (Join-Path $BuildTools "d8.bat") --min-api 21 --output $Dex22Out $realCls
if ($LASTEXITCODE -ne 0) { throw "d8 failed ($LASTEXITCODE)" }

$dexDump = & (Join-Path $BuildTools "dexdump.exe") -f (Join-Path $Dex22Out "classes.dex")
if ($LASTEXITCODE -ne 0) { throw "dexdump failed ($LASTEXITCODE)" }
$clsDesc = $dexDump | Select-String "Class descriptor"
if ($clsDesc.Count -ne 66) { throw "Expected 66 classes in dex, got $($clsDesc.Count)" }
$stubsInDex = $clsDesc | Where-Object { $_ -match "'Lx/|TextBoy|CanvasWrapper|FpsCountes|Layer;|ContextHolder|MicroActivity|SettingsActivitz" }
if ($stubsInDex) { throw "Stub classes leaked into classes22.dex!" }

Copy-Item -Force (Join-Path $Dex22Out "classes.dex") (Join-Path $RepoRoot "patched_dex\classes22.dex")

python (Join-Path $PSScriptRoot "repack_apk.py") --base-apk $BaseApk --out $UnsignedApk
if ($LASTEXITCODE -ne 0) { throw "repack_apk.py failed ($LASTEXITCODE)" }

if (Test-Path $AlignedApk) { Remove-Item -Force $AlignedApk }
& (Join-Path $BuildTools "zipalign.exe") -f -p 4 $UnsignedApk $AlignedApk
if ($LASTEXITCODE -ne 0) { throw "zipalign failed ($LASTEXITCODE)" }

$outDir = Split-Path -Parent ([System.IO.Path]::GetFullPath($OutApk))
if ($outDir) { New-Item -ItemType Directory -Force -Path $outDir | Out-Null }

& (Join-Path $BuildTools "apksigner.bat") sign --ks $Keystore --ks-key-alias $KeyAlias --ks-pass "pass:$StorePass" --key-pass "pass:$KeyPass" --out $OutApk $AlignedApk
if ($LASTEXITCODE -ne 0) { throw "apksigner sign failed ($LASTEXITCODE)" }

& (Join-Path $BuildTools "apksigner.bat") verify --verbose $OutApk
if ($LASTEXITCODE -ne 0) { throw "apksigner verify failed ($LASTEXITCODE)" }
