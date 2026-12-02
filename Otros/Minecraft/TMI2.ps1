# Tontacos Magicamente Industrializados 2

$ErrorActionPreference = "Stop"

$filesToDelete = @(
    "DistantHorizons-3.3.3-1.21.1-fabric-neoforge.jar"
    "dhturbo-neoforge-1.21.1-1.6.1.jar"
    "create_jetpack-forge-5.2.1.jar"
    "create_hypertube-0.6.1-NEOFORGE.jar"
    "jei-1.21.1-neoforge-19.76.1.484.jar"
    "mezz_config-1.21.1-neoforge-0.7.1-standalone.jar"
    "create_connected-1.3.4-mc1.21.1.jar"
    "bloodmagic-3.4.0-46-alpha.jar"
)

foreach ($file in $filesToDelete) {
    if (Test-Path -LiteralPath $file) {
        Write-Host "Borrando $file..." -ForegroundColor Yellow
        Remove-Item -LiteralPath $file -Force
    }
}

Write-Host ""

# Mods to download
$downloads = @(
    "https://cdn.modrinth.com/data/R7r9n6Wu/versions/guWxFvi4/railwaysuntold-1.21.1-neoforge-1.2.2.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/sMvUb4Rb/versions/qrcMVoBD/createdeco-2.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/ZM3tt6p1/versions/yzsE99E2/createdieselgenerators-1.21.1-1.3.16.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/esqWA0aQ/versions/tkTruHIA/Paraglider-neoforge-21.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/JcEFpckH/versions/9P9dNVUn/Create%20Aeronautics%20Gyroscope%20Stabilizers.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://mediafilez.forgecdn.net/files/9401/116/reggadium-neoforge-1.21.1-1.3-beta.jar"
    "https://cdn.modrinth.com/data/sH9tXU9f/versions/rLn2bDVE/createliquidfuel-3.0.0-1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/lMYIHZNH/versions/dxmPYimo/createbetterfps-1.21.1-1.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/5ZwdcRci/versions/EJzmEPZV/ImmediatelyFast-NeoForge-1.6.15%2B1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/gvQqBUqZ/versions/DDUrRVCA/lithium-neoforge-0.15.4%2Bmc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/Vg5TIO6d/versions/nu0SRAzo/create_connected-1.3.4-mc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/ihpnEd80/versions/yJiZnWZD/createcobblestone-1.5.1%2Bneoforge-1.21.1-160.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/fRiHVvU7/versions/5sIPA1To/emi-1.1.24%2B1.21.1%2Bneoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://mediafilez.forgecdn.net/files/8609/93/emicreatecompat-1.1.1.jar"
    "https://cdn.modrinth.com/data/KKb9KQzX/versions/vjb0hAWB/sable-dynamic-lights-1.21.1-2.0.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/AMCbgyVw/versions/dFBz1Le7/tipsmod-neoforge-1.21.1-21.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/6awFMFjR/versions/ITBE1E6c/ragdoll_reactions-1.21.1-0.8.0.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    "https://cdn.modrinth.com/data/dWU6xUnj/versions/DkktDPvc/create-cardboarded-conveynience-1.21.1-neoforge-1.0.0.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
)

foreach ($url in $downloads) {
    $filename = [System.IO.Path]::GetFileName(
        ([System.Uri]$url).AbsolutePath
    )

    if (Test-Path -LiteralPath $filename) {
        Write-Host "Ya existe: $filename" -ForegroundColor Green
        continue
    }

    Write-Host "Descargando: $filename..." -ForegroundColor Cyan

    try {
        Invoke-WebRequest -Uri $url -OutFile $filename
        Write-Host "Descargado: $filename" -ForegroundColor Green
    }
    catch {
        Write-Host "Descarga fallida: $filename" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Descargas completadas." -ForegroundColor Cyan

Read-Host "Pulsa Enter para salir"