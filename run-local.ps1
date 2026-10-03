$ErrorActionPreference = 'Stop'
$envFile = Join-Path $PSScriptRoot '.env'

if (-not (Test-Path -LiteralPath $envFile -PathType Leaf)) {
    throw "Arquivo .env nao encontrado. Copie .env.example para .env."
}

foreach ($line in [System.IO.File]::ReadAllLines($envFile)) {
    $entry = $line.Trim()
    if ($entry.Length -eq 0 -or $entry.StartsWith('#')) { continue }

    $separator = $entry.IndexOf('=')
    if ($separator -lt 1) { throw "Linha invalida no .env: $entry" }

    $name = $entry.Substring(0, $separator).Trim()
    if ($name -notmatch '^[A-Z][A-Z0-9_]*$') {
        throw "Nome de variavel invalido no .env: $name"
    }

    $value = $entry.Substring($separator + 1)
    [System.Environment]::SetEnvironmentVariable($name, $value, 'Process')
}

if ($env:APP_MODE -notin @('aws', 'mock')) {
    throw 'Defina APP_MODE=aws ou APP_MODE=mock no .env.'
}
if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    throw 'Maven nao encontrado no PATH.'
}
Write-Host "Iniciando Vignette com APP_MODE=$env:APP_MODE"

Push-Location $PSScriptRoot
try {
    & mvn jetty:run
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
