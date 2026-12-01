@echo off
setlocal
set "VIDEO_FLOW_REPAIR_FILE=%~f0"
powershell.exe -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create(([IO.File]::ReadAllText($env:VIDEO_FLOW_REPAIR_FILE) -split '(?m)^#--POWERSHELL--\r?$',2)[1]))"
set "VIDEO_FLOW_REPAIR_EXIT=%errorlevel%"
if not "%VIDEO_FLOW_REPAIR_EXIT%"=="0" if not defined CI pause
exit /b %VIDEO_FLOW_REPAIR_EXIT%
#--POWERSHELL--
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Temporary = $null
try {
    Add-Type -AssemblyName System.Windows.Forms
    $InstallRoot = $env:VIDEO_FLOW_UPDATE_ROOT
    $Archive = $env:VIDEO_FLOW_UPDATE_ARCHIVE
    if (!$InstallRoot) {
        $Folder = New-Object Windows.Forms.FolderBrowserDialog
        $Folder.Description = 'Select your EXISTING VideoFlow folder (with Start.bat and data)'
        try { if ($Folder.ShowDialog() -ne 'OK') { throw 'Update cancelled.' }; $InstallRoot = $Folder.SelectedPath }
        finally { $Folder.Dispose() }
    }
    if (!(Test-Path -LiteralPath (Join-Path $InstallRoot 'package-manifest.json')) -or !(Test-Path -LiteralPath (Join-Path $InstallRoot 'app\windows\Manage.ps1'))) { throw 'Select the installed VideoFlow folder, not the new ZIP or Downloads.' }
    if (!$Archive) {
        $File = New-Object Windows.Forms.OpenFileDialog
        $File.Title = 'Select the NEW VideoFlow ZIP'
        $File.Filter = 'VideoFlow ZIP|VideoFlow-*-Windows-x64.zip|ZIP files|*.zip'
        try { if ($File.ShowDialog() -ne 'OK') { throw 'Update cancelled.' }; $Archive = $File.FileName }
        finally { $File.Dispose() }
    }
    $Archive = [IO.Path]::GetFullPath($Archive)
    $Temporary = Join-Path ([IO.Path]::GetTempPath()) ('VideoFlow-repair-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $Temporary | Out-Null
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $Zip = [IO.Compression.ZipFile]::OpenRead($Archive)
    try {
        $ManifestEntry = $Zip.GetEntry('package-manifest.json')
        if (!$ManifestEntry -or $ManifestEntry.Length -gt 1048576) { throw 'Package manifest missing or too large.' }
        $Reader = New-Object IO.StreamReader($ManifestEntry.Open())
        try { $Manifest = $Reader.ReadToEnd() | ConvertFrom-Json } finally { $Reader.Dispose() }
        if ([version]$Manifest.version -lt [version]'0.6.16') { throw 'Select VideoFlow 0.6.16 or newer.' }
        foreach ($Name in @('app/windows/Manage.ps1','app/windows/Proxy.ps1','app/windows/MediaRuntime.ps1')) {
            $Entry = $Zip.GetEntry($Name)
            if (!$Entry -or $Entry.Length -gt 1048576) { throw 'Updater file missing or too large.' }
            $Destination = Join-Path $Temporary ([IO.Path]::GetFileName($Name))
            [IO.Compression.ZipFileExtensions]::ExtractToFile($Entry,$Destination)
            if ((Get-FileHash $Destination -Algorithm SHA256).Hash.ToLowerInvariant() -ne $Manifest.files.$Name) { throw 'Updater checksum mismatch.' }
        }
    } finally { $Zip.Dispose() }
    # Execute the verified NEW updater against the existing installation. The
    # old launcher's proxy import is never run. App/data/config backup and full
    # archive integrity checks remain in the updater.
    & powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -File (Join-Path $Temporary 'Manage.ps1') -Action Update -InstallationRoot $InstallRoot -Archive $Archive -NoBrowser
    if ($LASTEXITCODE -ne 0) { throw 'Update failed. See the error above; retain your installed folder.' }
    if (!$env:VIDEO_FLOW_UPDATE_ROOT) { Start-Process 'http://127.0.0.1:8787' }
    Write-Host 'Update complete.'
} catch { Write-Host $_.Exception.Message -ForegroundColor Red; exit 1 }
finally { if ($Temporary -and (Test-Path -LiteralPath $Temporary)) { Remove-Item -LiteralPath $Temporary -Recurse -Force } }
