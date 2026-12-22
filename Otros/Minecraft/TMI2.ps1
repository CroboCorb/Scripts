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
    "acedium-0.4.2+mc1.21.1.jar"

    <# Sección de versiones de mod antiguas #>
    "DistantHorizons-3.3.3-1.21.1-fabric-neoforge.jar"
    "sable_player_ragdoll-1.21.1-0.7.2.jar"
    "ragdoll_reactions-1.21.1-0.7.0.jar"
    "SSRD-1.8.8-1.21.1.jar"
    "sable-neoforge-1.21.1-2.0.7.jar"
)

foreach ($file in $filesToDelete) {
    if (Test-Path -LiteralPath $file) {
        Write-Host "Borrando $file..." -ForegroundColor Yellow
        Remove-Item -LiteralPath $file -Force
    }
}

Write-Host ""

$downloads = @(
    <# Create Deco (2.1.3) #> "https://cdn.modrinth.com/data/sMvUb4Rb/versions/qrcMVoBD/createdeco-2.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create Diesel Generators (1.3.16) #> "https://cdn.modrinth.com/data/ZM3tt6p1/versions/yzsE99E2/createdieselgenerators-1.21.1-1.3.16.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Paraglider (21.1.5) #> "https://cdn.modrinth.com/data/esqWA0aQ/versions/tkTruHIA/Paraglider-neoforge-21.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Reggadium (1.1.3 beta) #> "https://mediafilez.forgecdn.net/files/9401/116/reggadium-neoforge-1.21.1-1.3-beta.jar"
    <# Create Better FPS (1.1.5) #> "https://cdn.modrinth.com/data/lMYIHZNH/versions/dxmPYimo/createbetterfps-1.21.1-1.1.5.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Immediately Fast (1.6.15) #> "https://cdn.modrinth.com/data/5ZwdcRci/versions/EJzmEPZV/ImmediatelyFast-NeoForge-1.6.15%2B1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Lithium (0.15.4) #> "https://cdn.modrinth.com/data/gvQqBUqZ/versions/DDUrRVCA/lithium-neoforge-0.15.4%2Bmc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create Cobblestone (1.5.1) #> "https://cdn.modrinth.com/data/ihpnEd80/versions/yJiZnWZD/createcobblestone-1.5.1%2Bneoforge-1.21.1-160.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Sable - Dynamic Lights (2.0.1) #> "https://cdn.modrinth.com/data/KKb9KQzX/versions/vjb0hAWB/sable-dynamic-lights-1.21.1-2.0.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Tips (21.1.3) #> "https://cdn.modrinth.com/data/AMCbgyVw/versions/dFBz1Le7/tipsmod-neoforge-1.21.1-21.1.3.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Sable: Ragdolls (0.8.1) #> "https://cdn.modrinth.com/data/I3mWDgfy/versions/7VQ9pGev/sable_player_ragdoll-1.21.1-0.8.1.jar?mr_download_reason=standalone"
    <# Ragdoll Reactions (0.8.1) #> "https://cdn.modrinth.com/data/6awFMFjR/versions/ITBE1E6c/ragdoll_reactions-1.21.1-0.8.0.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Ok Zoomer (10.0.0) #> "https://cdn.modrinth.com/data/aXf2OSFU/versions/AkPuuAgJ/ok_zoomer-neo-10.0.0-beta.13.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Continuity (3.0.12) #> "https://cdn.modrinth.com/data/AOAMhINn/versions/E2mMwvYG/ContinuityNeoForge-3.0.12%2B1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Waystones - Sable (1.0.7) #> "https://cdn.modrinth.com/data/BxhPGfcK/versions/Wot8Pf4C/waystonessable-1.0.7.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Aeroworks (1.5.0) #> "https://mediafilez.forgecdn.net/files/8743/51/aeroworks-1.5.0.jar"
    <# Gadgets and Gizmos (2.1.3) #> "https://mediafilez.forgecdn.net/files/9960/565/gadgets-and-gizmos-bundled-2.1.3.jar"
    <# Distant Horizons (3.4.1) #> "https://cdn.modrinth.com/data/uCdwusMi/versions/BoqqUsRP/DistantHorizons-3.4.1-1.21.1-fabric-neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Separate Sable Render Distance (2.1.1) #> "https://cdn.modrinth.com/data/fJ183v3D/versions/1yrCelAs/SSRD-2.1.1-beta-1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Corail Tombstone (9.5.6) #> "https://mediafilez.forgecdn.net/files/8842/741/tombstone-neoforge-1.21.1-9.5.6.jar"
    <# Drive by Sable (r2.1.0) #> "https://mediafilez.forgecdn.net/files/9521/524/drivebysable-r2.1.0.jar"
    
    <# Inventory Sort NF (1.7) #> "https://mediafilez.forgecdn.net/files/7618/576/inventory_sort_neoforge-1.7-fix.jar"
    <# Lanterns Belong on Walls (3.5.1) #> "https://cdn.modrinth.com/data/V1CFwy2A/versions/SYlUMBPO/walllanterns-3.5.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Torchmaster (21.1.12) #> "https://mediafilez.forgecdn.net/files/8844/804/torchmaster-neoforge-1.21.1-21.1.12.jar"

    <# Create: Warhorn (1.0.1) #> "https://mediafilez.forgecdn.net/files/8834/274/createwarhorn-1.0.1.jar"

    <# EMI (1.1.24) #> "https://cdn.modrinth.com/data/fRiHVvU7/versions/5sIPA1To/emi-1.1.24%2B1.21.1%2Bneoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# EMI - Create Compat (1.1.1) #> "https://mediafilez.forgecdn.net/files/8609/93/emicreatecompat-1.1.1.jar"

    <# Charcoal Block #> "https://cdn.modrinth.com/data/MRrHFOwk/versions/cfdWAQlo/charcoal_plus-1.5.0-neoforge-1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# Create: Cardan Shafts (0.1.6) #> "https://mediafilez.forgecdn.net/files/8146/378/create_cardan_shafts-0.1.6.jar"

    <# Create: Ultimate Factory (2.2.4) #> "https://mediafilez.forgecdn.net/files/8038/954/create_ultimate_factory-2.2.4-neoforge-1.21.1.jar"
    <# Custom NPCs: Neoforge #> "https://cdn.modrinth.com/data/vFAmwl6B/versions/5gdSEvLv/CustomNPCs-Unofficial-NeoForge-1.21.1.20241226.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"

    <# ModernFix #> "https://cdn.modrinth.com/data/nmDcB62a/versions/bxqTIGhS/modernfix-neoforge-5.28.0%2Bmc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Dynamic FPS #> "https://cdn.modrinth.com/data/LQ3K71Q1/versions/T238FZpQ/dynamic-fps-3.11.4%2Bminecraft-1.21.0-neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Cloth Config V15 API #> "https://cdn.modrinth.com/data/9s6osm5g/versions/hKRoaPL6/cloth-config-15.0.166-neoforge.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Entity Culling #> "https://cdn.modrinth.com/data/NNAgCjsB/versions/pp9lpd91/entityculling-neoforge-1.12.3-mc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create: Mobile Packages #> "https://cdn.modrinth.com/data/1vXRfEHZ/versions/xSPt2JXH/create_mobile_packages-1.21.1-0.7.8.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create: Stressbound #> "https://cdn.modrinth.com/data/DtA4C6Hk/versions/OSTDA4hH/create_stressbound-1.2.11.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    <# Create: Powerloader #> "https://cdn.modrinth.com/data/wPQ6GgFE/versions/3Y4r0ItR/create_power_loader-2.0.5-mc1.21.1.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
    
    <# NEOTinker Leveling #> "https://mediafilez.forgecdn.net/files/9862/904/tinkerleveling-1.0.0.jar"
    <# Diagonal Fences #> "https://mediafilez.forgecdn.net/files/5918/197/DiagonalFences-v21.1.1-1.21.1-NeoForge.jar"
    <# PuzzlesLib #> "https://mediafilez.forgecdn.net/files/5838/627/PuzzlesLib-v21.1.22-1.21.1-NeoForge.jar"

    <# Sable 2.0.7 #> "https://cdn.modrinth.com/data/T9PomCSv/versions/vmXpTRHT/sable-neoforge-1.21.1-2.0.7.jar?mr_download_reason=standalone&mr_game_version=1.21.1&mr_loader=neoforge"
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