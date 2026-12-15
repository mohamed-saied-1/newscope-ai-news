[CmdletBinding()]
param(
    [string]$ProjectRoot = '',
    [string]$OutputDirectory = (Join-Path $env:USERPROFILE 'Downloads'),
    [switch]$IncludeModelWeights,
    [switch]$IncludeLargeFiles,
    [int]$MaxFileMB = 20
)

$ErrorActionPreference = 'Stop'

Write-Host ''
Write-Host 'NEWSCOPE GitHub Source Collector' -ForegroundColor Cyan
Write-Host 'This script creates a review ZIP of source files for repository preparation.'
Write-Host 'It excludes environments, secrets, raw datasets, and model weights by default.'
Write-Host ''

if ([string]::IsNullOrWhiteSpace($ProjectRoot)) {
    $ProjectRoot = Read-Host 'Paste the full path to your NEWSCOPE project folder'
}
if ([string]::IsNullOrWhiteSpace($ProjectRoot)) { throw 'ProjectRoot is required.' }
if (-not (Test-Path -LiteralPath $ProjectRoot -PathType Container)) {
    throw "Project folder not found: $ProjectRoot"
}
$ProjectRoot = (Resolve-Path -LiteralPath $ProjectRoot).Path.TrimEnd('\')

if (-not (Test-Path -LiteralPath $OutputDirectory)) {
    New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
}
$OutputDirectory = (Resolve-Path -LiteralPath $OutputDirectory).Path
$Stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$Stage = Join-Path $env:TEMP "NEWSCOPE_SOURCE_COLLECTION_$Stamp"
$Payload = Join-Path $Stage 'project-source'
New-Item -ItemType Directory -Path $Payload -Force | Out-Null

$ExcludedDirectories = @(
    '.git', '.venv', 'venv', 'env', 'ENV', 'node_modules', '__pycache__',
    '.pytest_cache', '.mypy_cache', '.ruff_cache', '.next', 'dist', 'build',
    'coverage', '.idea', '.vscode', 'site-packages', 'wandb', 'runs', 'lightning_logs',
    '.ssh', '.aws', '.azure', '.gnupg', '__MACOSX'
)
$SecretNames = @('.env', '.env.local', '.env.development', '.env.production', '.npmrc', '.pypirc', '.git-credentials', 'credentials.json', 'service-account.json', 'id_rsa', 'id_ed25519', 'known_hosts')
$BlockedExtensions = @('.pem', '.key', '.p12', '.pfx', '.jks', '.keystore', '.sqlite', '.db', '.log')
$WeightExtensions = @('.pt', '.pth', '.ckpt', '.safetensors', '.onnx', '.h5', '.pb')
$ArchiveExtensions = @('.zip', '.7z', '.rar', '.tar', '.gz')
$Copied = New-Object System.Collections.Generic.List[object]
$Skipped = New-Object System.Collections.Generic.List[object]

$Files = Get-ChildItem -LiteralPath $ProjectRoot -File -Recurse -Force -ErrorAction SilentlyContinue
foreach ($File in $Files) {
    $Relative = $File.FullName.Substring($ProjectRoot.Length).TrimStart('\')
    $Segments = $Relative -split '[\\/]'
    $Reason = $null

    foreach ($Segment in $Segments) {
        if ($ExcludedDirectories -contains $Segment) { $Reason = "Excluded directory: $Segment"; break }
    }

    $Name = $File.Name.ToLowerInvariant()
    $Ext = $File.Extension.ToLowerInvariant()
    if (-not $Reason -and ($SecretNames -contains $Name -or ($Name.StartsWith('.env.') -and $Name -ne '.env.example'))) { $Reason = 'Potential secret or local environment file' }
    if (-not $Reason -and $BlockedExtensions -contains $Ext) { $Reason = "Blocked extension: $Ext" }

    # Exclude sizable raw corpora/datasets, while retaining small metrics CSV files.
    $RawDataSegments = @('data', 'dataset', 'datasets', 'corpus', 'raw')
    $RawDataExtensions = @('.csv', '.tsv', '.jsonl', '.parquet', '.txt', '.json')
    if (-not $Reason -and ($Segments | Where-Object { $RawDataSegments -contains $_ }) -and $RawDataExtensions -contains $Ext -and $File.Length -gt 5MB) { $Reason = 'Large raw dataset/corpus file' }
    if (-not $Reason -and $WeightExtensions -contains $Ext -and -not $IncludeModelWeights) { $Reason = 'Model weights excluded by default (use -IncludeModelWeights only after review)' }
    if (-not $Reason -and $ArchiveExtensions -contains $Ext) { $Reason = "Nested archive excluded: $Ext" }

    $SizeMB = [math]::Round($File.Length / 1MB, 2)
    if (-not $Reason -and $File.Length -gt ($MaxFileMB * 1MB) -and -not $IncludeLargeFiles) { $Reason = "Larger than configured limit ($MaxFileMB MB)" }
    if (-not $Reason -and $File.Length -gt 95MB) { $Reason = 'Over 95 MB; cannot be safely pushed as a normal GitHub file' }

    if ($Reason) {
        $Skipped.Add([pscustomobject]@{ Path=$Relative; SizeMB=$SizeMB; Reason=$Reason })
        continue
    }

    $Destination = Join-Path $Payload $Relative
    $Parent = Split-Path -Parent $Destination
    if (-not (Test-Path -LiteralPath $Parent)) { New-Item -ItemType Directory -Path $Parent -Force | Out-Null }
    Copy-Item -LiteralPath $File.FullName -Destination $Destination -Force
    $Hash = (Get-FileHash -LiteralPath $Destination -Algorithm SHA256).Hash
    $Copied.Add([pscustomobject]@{ Path=$Relative; SizeBytes=$File.Length; SizeMB=$SizeMB; SHA256=$Hash })
}

$Manifest = [pscustomobject]@{
    project_folder = (Split-Path -Leaf $ProjectRoot)
    created_at = (Get-Date).ToString('o')
    include_model_weights = [bool]$IncludeModelWeights
    max_file_mb = $MaxFileMB
    copied_count = $Copied.Count
    skipped_count = $Skipped.Count
    copied_files = @($Copied)
    skipped_files = @($Skipped)
}
$Manifest | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $Payload 'collection-manifest.json') -Encoding UTF8

$Report = @(
    'NEWSCOPE SOURCE COLLECTION REPORT',
    "Created: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')",
    "Source: $ProjectRoot",
    "Copied files: $($Copied.Count)",
    "Skipped files: $($Skipped.Count)",
    '',
    'Review collection-manifest.json before sharing or publishing.',
    'Secrets, local environments, raw databases and model weights are excluded by default.'
)
$Report | Set-Content -LiteralPath (Join-Path $Payload 'COLLECTION-REPORT.txt') -Encoding UTF8

$ZipPath = Join-Path $OutputDirectory "NEWSCOPE_SOURCE_COLLECTION_$Stamp.zip"
Compress-Archive -Path (Join-Path $Payload '*') -DestinationPath $ZipPath -CompressionLevel Optimal -Force

Write-Host ''
Write-Host 'Collection completed.' -ForegroundColor Green
Write-Host "Copied:  $($Copied.Count) files"
Write-Host "Skipped: $($Skipped.Count) files"
Write-Host "ZIP:     $ZipPath" -ForegroundColor Cyan
Write-Host ''
Write-Host 'Before uploading the ZIP here, inspect collection-manifest.json and make sure no private files were included.' -ForegroundColor Yellow
