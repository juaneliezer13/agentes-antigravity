param(
    [switch]$Uninstall
)

$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetBase = Join-Path $HOME ".gemini\config"
$TargetAgents = Join-Path $TargetBase "agents"
$TargetSkills = Join-Path $TargetBase "skills"

function Sync-Link {
    param(
        [string]$Source,
        [string]$Destination
    )
    $Name = Split-Path -Leaf $Source

    if ($Uninstall) {
        if (Test-Path $Destination) {
            $Item = Get-Item $Destination -Force
            if ($Item.LinkType -in @("Junction", "SymbolicLink")) {
                Remove-Item $Destination -Force
                Write-Host "  [eliminado] $Destination"
            }
        }
        return
    }

    if (Test-Path $Destination) {
        $Item = Get-Item $Destination -Force
        if ($Item.LinkType -in @("Junction", "SymbolicLink")) {
            Remove-Item $Destination -Force
        } else {
            $Backup = "$Destination.bak.$(Get-Date -Format 'yyyyMMddHHmmss')"
            Write-Host "  [respaldo]  $Destination movido a $Backup"
            Move-Item $Destination $Backup
        }
    }

    New-Item -ItemType Junction -Path $Destination -Target $Source | Out-Null
    Write-Host "  [enlazado]  $Name -> $Source"
}

if (-not $Uninstall) {
    Write-Host "Instalando agentes y skills globales desde: $RepoDir"
    New-Item -ItemType Directory -Force -Path $TargetAgents, $TargetSkills | Out-Null
} else {
    Write-Host "Desinstalando enlaces de agentes y skills de: $RepoDir"
}

Write-Host "`nAgentes:"
Get-ChildItem -Path (Join-Path $RepoDir "agents") -Directory | ForEach-Object {
    Sync-Link -Source $_.FullName -Destination (Join-Path $TargetAgents $_.Name)
}

Write-Host "`nSkills:"
Get-ChildItem -Path (Join-Path $RepoDir "skills") -Directory | ForEach-Object {
    Sync-Link -Source $_.FullName -Destination (Join-Path $TargetSkills $_.Name)
}

if (-not $Uninstall) {
    Write-Host "`nInstalación completada."
    if (Get-Command agy -ErrorAction SilentlyContinue) {
        Write-Host "`nVerificando descubrimiento con 'agy agents':"
        agy agents
    }
} else {
    Write-Host "`nDesinstalación completada."
}
