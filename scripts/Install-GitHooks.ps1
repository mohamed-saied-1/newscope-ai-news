$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Push-Location $RepoRoot
try {
    $Git = Get-Command git -ErrorAction Stop
    git rev-parse --is-inside-work-tree *> $null
    if ($LASTEXITCODE -ne 0) { throw 'This folder is not a Git repository yet. Create it in GitHub Desktop first.' }
    $Bash = Get-Command bash -ErrorAction SilentlyContinue
    if ($Bash) {
        & $Bash.Source -lc 'chmod +x .githooks/pre-commit .githooks/commit-msg .githooks/pre-push'
        if ($LASTEXITCODE -ne 0) { Write-Warning 'Could not set executable bits automatically; Git Bash permissions may need manual adjustment.' }
    }
    git config core.hooksPath .githooks
    if ($LASTEXITCODE -ne 0) { throw 'Could not configure core.hooksPath.' }
    Write-Host 'NEWSCOPE Git hooks are enabled.' -ForegroundColor Green
    Write-Host 'Configured hooks: pre-commit, commit-msg, pre-push.'
    Write-Host 'Git for Windows runs these Bash scripts through its bundled shell.'
} finally {
    Pop-Location
}
