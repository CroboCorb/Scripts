# Tontacos Magicamente Industrializados 2

$ErrorActionPreference = "Stop"

$filesToDelete = @(
    "dhturbo-neoforge-1.21.1-1.6.1.jar"
    "create_jetpack-forge-5.2.1.jar"
    "create_hypertube-0.6.1-NEOFORGE.jar"
    "create_connected-1.3.4-mc1.21.1.jar"
    "bloodmagic-3.4.0-46-alpha.jar"
    "createliquidfuel-3.0.0-1.21.1.jar"
    "create-cardboarded-conveynience-1.21.1-neoforge-1.0.0.jar"
    "mca-se-NeoForge-1.21.1-v1.0.1.jar"
    "Create%20Aeronautics%20Gyroscope%20Stabilizers.jar"
    "corpse-neoforge-1.21.1-1.1.22.jar"
    "jei-1.21.1-neoforge-19.76.1.484.jar"
    "mezz_config-1.21.1-neoforge-0.7.1-standalone.jar"
    "createaddition-1.7.2.jar"
)

foreach ($file in $filesToDelete) {
    if (Test-Path -LiteralPath $file) {
        Write-Host "Borrando $file..." -ForegroundColor Yellow
        Remove-Item -LiteralPath $file -Force
    }
}

Write-Host ""

$downloads = @(
    <# Railways Untold #> "https://cdn.modrinth.com/data/R7r9n6Wu/versions/guWxFvi4/railwaysuntold-1.21.1-neoforge-1.2.2.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create Deco #> "https://cdn.modrinth.com/data/sMvUb4Rb/versions/qrcMVoBD/createdeco-2.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create Diesel Generators #> "https://cdn.modrinth.com/data/ZM3tt6p1/versions/yzsE99E2/createdieselgenerators-1.21.1-1.3.16.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Paraglider #> "https://cdn.modrinth.com/data/esqWA0aQ/versions/tkTruHIA/Paraglider-neoforge-21.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Reggadium #> "https://mediafilez.forgecdn.net/files/9401/116/reggadium-neoforge-1.21.1-1.3-beta.jar"
    <# Create Better FPS #> "https://cdn.modrinth.com/data/lMYIHZNH/versions/dxmPYimo/createbetterfps-1.21.1-1.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Immediately Fast #> "https://cdn.modrinth.com/data/5ZwdcRci/versions/EJzmEPZV/ImmediatelyFast-NeoForge-1.6.15%2B1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Lithium #> "https://cdn.modrinth.com/data/gvQqBUqZ/versions/DDUrRVCA/lithium-neoforge-0.15.4%2Bmc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create Cobblestone #> "https://cdn.modrinth.com/data/ihpnEd80/versions/yJiZnWZD/createcobblestone-1.5.1%2Bneoforge-1.21.1-160.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Sable - Dynamic Lights #> "https://cdn.modrinth.com/data/KKb9KQzX/versions/vjb0hAWB/sable-dynamic-lights-1.21.1-2.0.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Tips #> "https://cdn.modrinth.com/data/AMCbgyVw/versions/dFBz1Le7/tipsmod-neoforge-1.21.1-21.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Sable - Player Ragdoll #> "https://mediafilez.forgecdn.net/files/8295/399/sable_player_ragdoll-1.21.1-0.7.2.jar"
    <# Ragdoll Reactions #> "https://mediafilez.forgecdn.net/files/8281/400/ragdoll_reactions-1.21.1-0.7.0.jar"

    <# Ok Zoomer #> "https://cdn.modrinth.com/data/aXf2OSFU/versions/AkPuuAgJ/ok_zoomer-neo-10.0.0-beta.13.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Continuity #> "https://cdn.modrinth.com/data/AOAMhINn/versions/E2mMwvYG/ContinuityNeoForge-3.0.12%2B1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Waystones - Sable #> "https://cdn.modrinth.com/data/BxhPGfcK/versions/Wot8Pf4C/waystonessable-1.0.7.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Aeroworks #> "https://mediafilez.forgecdn.net/files/8743/51/aeroworks-1.5.0.jar"
    <# Gadgets and Gizmos #> "https://mediafilez.forgecdn.net/files/9960/565/gadgets-and-gizmos-bundled-2.1.3.jar"
    <# Distant Horizons #> "https://cdn.modrinth.com/data/uCdwusMi/versions/9w34y8ai/DistantHorizons-3.3.3-1.21.1-fabric-neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Separate Sable Render Distance #> "https://cdn.modrinth.com/data/fJ183v3D/versions/Zdhm9p2k/SSRD-1.8.8-1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Corail Tombstone #> "https://mediafilez.forgecdn.net/files/8842/741/tombstone-neoforge-1.21.1-9.5.6.jar"
    <# Drive by Sable #> "https://mediafilez.forgecdn.net/files/9521/524/drivebysable-r2.1.0.jar"
    
    <# Inventory Sort NF #> "https://mediafilez.forgecdn.net/files/7618/576/inventory_sort_neoforge-1.7-fix.jar"
    <# Lanterns Belong on Walls #> "https://cdn.modrinth.com/data/V1CFwy2A/versions/SYlUMBPO/walllanterns-3.5.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Torchmaster #> "https://mediafilez.forgecdn.net/files/8844/804/torchmaster-neoforge-1.21.1-21.1.12.jar"

    <# Create: Warhorn #> "https://mediafilez.forgecdn.net/files/8834/274/createwarhorn-1.0.1.jar"

    <# EMI #> "https://cdn.modrinth.com/data/fRiHVvU7/versions/5sIPA1To/emi-1.1.24%2B1.21.1%2Bneoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# EMI - Create Compat #> "https://mediafilez.forgecdn.net/files/8609/93/emicreatecompat-1.1.1.jar"

    <# Charcoal Block #> "https://cdn.modrinth.com/data/MRrHFOwk/versions/cfdWAQlo/charcoal_plus-1.5.0-neoforge-1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Create: Cardan Shafts #> "https://mediafilez.forgecdn.net/files/8146/378/create_cardan_shafts-0.1.6.jar"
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
Write-Host ""

Read-Host "Pulsa Enter para salir"