param([string]$Python = 'python')
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & cargo +1.98.1 build --locked --release -p truekeys-runtime --features standin --target-dir target/standin
    if ($LASTEXITCODE -ne 0) { throw 'Runtime build failed' }
    & $Python tools/build_icon_library.py
    if ($LASTEXITCODE -ne 0) { throw 'Icon library build failed; install Pillow for this Python' }
    Push-Location installer
    try {
        & cargo +1.98.1 build --locked --release --target x86_64-pc-windows-msvc
        if ($LASTEXITCODE -ne 0) { throw 'Installer build failed' }
    } finally { Pop-Location }
    Write-Output 'Runtime: target/standin/x86_64-pc-windows-msvc/release/truekeys_runtime.dll'
    Write-Output 'Installer: installer/target/x86_64-pc-windows-msvc/release/truekeys-installer.exe'
} finally { Pop-Location }
