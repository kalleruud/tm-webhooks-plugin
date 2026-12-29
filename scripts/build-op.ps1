[CmdletBinding()]
param(
    [ValidateSet("all", "shared", "unified", "diagnostics")]
    [string]$Target = "all",
    [string]$OutputDirectory
)

$ErrorActionPreference = "Stop"

$repositoryRoot = Split-Path -Parent $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $OutputDirectory = Join-Path $repositoryRoot "dist"
} elseif (-not [System.IO.Path]::IsPathRooted($OutputDirectory)) {
    $OutputDirectory = Join-Path (Get-Location) $OutputDirectory
}

$sourcePath = Join-Path $repositoryRoot "src"
if (-not (Test-Path -LiteralPath $sourcePath -PathType Container)) {
    throw "Could not find $sourcePath"
}

$outputDirectoryPath = [System.IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Force -Path $outputDirectoryPath | Out-Null

$manifestPath = Join-Path $repositoryRoot "info.toml"
if (-not (Test-Path -LiteralPath $manifestPath -PathType Leaf)) {
    throw "Could not find $manifestPath"
}

$temporaryDirectory = Join-Path ([System.IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $temporaryDirectory | Out-Null
try {
    $temporaryZip = Join-Path $temporaryDirectory "plugin.zip"
    $artifactPath = Join-Path $outputDirectoryPath "tm-webhooks.op"
    $inputs = @($manifestPath, $sourcePath)
    if ($Target -eq "diagnostics") {
        $probe = Join-Path $repositoryRoot "dev/probe"
        foreach ($file in "Probe.as", "Stream.as", "Queues.as", "turbo.as", "next.as") {
            if (-not (Test-Path -LiteralPath (Join-Path $probe $file) -PathType Leaf)) {
                throw "Missing $file in $probe. Update this checkout before building diagnostics."
            }
        }
        $manifest = [System.IO.File]::ReadAllText($manifestPath)
        $manifest = $manifest -replace '(?m)^name = [^\r\n]+', 'name = "TM Webhooks (Development)"'
        $manifest = $manifest -replace '(?m)^siteid = [^\r\n]+\r?\n?', ''
        $developmentManifest = Join-Path $temporaryDirectory "info.toml"
        [System.IO.File]::WriteAllText($developmentManifest, $manifest, [System.Text.UTF8Encoding]::new($false))
        $inputs = @($developmentManifest, $sourcePath, $probe)
    }
    Compress-Archive -LiteralPath $inputs -DestinationPath $temporaryZip -CompressionLevel Optimal
    Copy-Item -LiteralPath $temporaryZip -Destination $artifactPath -Force
    # Keep the previous development archive without loading two plugins.
    $legacy = Join-Path $outputDirectoryPath "tm-webhooks-dev.op"
    if (Test-Path -LiteralPath $legacy -PathType Leaf) {
        $backup = "$legacy.disabled"
        if (Test-Path -LiteralPath $backup) {
            $backup = "$legacy.$([guid]::NewGuid()).disabled"
        }
        Move-Item -LiteralPath $legacy -Destination $backup -ErrorAction Stop
        Write-Output "Disabled previous development plugin at $backup"
    }
    Write-Output "Created $artifactPath"
} finally {
    Remove-Item -LiteralPath $temporaryDirectory -Recurse -Force -ErrorAction SilentlyContinue
}
