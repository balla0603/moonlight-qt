# Run from a fresh Moonlight Qt checkout in an x64 Qt MSVC shell.
# The upstream scripts refresh libs\windows and their own build directories.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath 'scripts\build-arch.bat') -or
    -not (Test-Path -LiteralPath 'moonlight-common-c\moonlight-common-c\src\Connection.c')) {
    throw 'Start in the Moonlight Qt project root with all submodules checked out.'
}
if ((Get-Location).Path -match '[ !&()%]') { throw 'Use a short simple path such as C:\ML\moonlight-qt.' }
if ((Test-Path -LiteralPath 'build') -or
    ((Test-Path -LiteralPath 'libs\windows') -and (Get-ChildItem -LiteralPath 'libs\windows' -Force))) {
    throw 'Please build in a fresh checkout. Existing Windows dependencies and builds must be preserved.'
}
$qmake = (Get-Command qmake.exe).Source
if ($qmake -notmatch '\\msvc\d+_64\\bin\\qmake.exe$') { throw 'Use the x64 Qt MSVC kit.' }
Get-Command windeployqt.exe, 7z.exe, git.exe -ErrorAction Stop | Out-Null
& .\setup-deps.ps1
if ($LASTEXITCODE -ne 0) { throw 'Dependency setup failed.' }
& .\scripts\build-arch.bat release x64
if ($LASTEXITCODE -ne 0) { throw 'Moonlight build failed.' }
$packages = @(Get-ChildItem -Path 'build\installer-x64-release\MoonlightPortable-x64-*.zip' -File)
if ($packages.Count -ne 1) { throw 'Expected one portable x64 ZIP.' }
Get-FileHash -LiteralPath $packages[0].FullName -Algorithm SHA256
