# Script para crear el release de ArcadiaRO Homunculus AI

# Definir nombre del release
$releaseName = 'ArcadiaRO_Homunculus_AI_v1.55'
$releaseZip = $releaseName + '.zip'

# Eliminar ZIP anterior si existe
if (Test-Path $releaseZip) {
    Remove-Item $releaseZip -Force
    Write-Host "Archivo ZIP anterior eliminado"
}

# Crear directorio temporal
$tempDir = 'temp_release'
if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}
New-Item -ItemType Directory -Path $tempDir | Out-Null
Write-Host "Directorio temporal creado"

# Copiar archivos principales .lua
Write-Host "Copiando archivos .lua..."
Copy-Item 'AI.lua' $tempDir
Copy-Item 'AI_M.lua' $tempDir
Copy-Item 'AI_main.lua' $tempDir
Copy-Item 'AzzyUtil.lua' $tempDir
Copy-Item 'A_Friends.lua' $tempDir
Copy-Item 'Const_.lua' $tempDir
Copy-Item 'Defaults.lua' $tempDir
Copy-Item 'H_Avoid.lua' $tempDir
Copy-Item 'H_Config.lua' $tempDir
Copy-Item 'H_Extra.lua' $tempDir
Copy-Item 'H_PVP_Tact.lua' $tempDir
Copy-Item 'H_SkillList.lua' $tempDir
Copy-Item 'H_Tactics.lua' $tempDir
Copy-Item 'M_Config.lua' $tempDir
Copy-Item 'M_Extra.lua' $tempDir
Copy-Item 'M_PVP_Tact.lua' $tempDir
Copy-Item 'M_SkillList.lua' $tempDir
Copy-Item 'M_Tactics.lua' $tempDir
Copy-Item 'Mob_ID.lua' $tempDir
Copy-Item 'Stubs.lua' $tempDir
Copy-Item 'twRO.lua' $tempDir

# Copiar ejecutable y documentación
Write-Host "Copiando ejecutable y documentación..."
Copy-Item 'AzzyAIConfig.exe' $tempDir
Copy-Item 'Documentation.pdf' $tempDir
Copy-Item 'Changelog.txt' $tempDir

# Copiar archivos README
Write-Host "Copiando archivos README..."
Copy-Item 'README.md' $tempDir
Copy-Item 'INSTALACION.md' $tempDir

# Crear directorio data y copiar archivos base
Write-Host "Creando directorio data..."
New-Item -ItemType Directory -Path "$tempDir\data" | Out-Null
Copy-Item 'data\dummy.txt' "$tempDir\data"
if (Test-Path 'data\test.txt') {
    Copy-Item 'data\test.txt' "$tempDir\data"
}

# Crear el ZIP
Write-Host "Creando archivo ZIP..."
Compress-Archive -Path "$tempDir\*" -DestinationPath $releaseZip -CompressionLevel Optimal

# Limpiar directorio temporal
Write-Host "Limpiando archivos temporales..."
Remove-Item $tempDir -Recurse -Force

# Mostrar resultado
if (Test-Path $releaseZip) {
    $fileSize = (Get-Item $releaseZip).Length / 1MB
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "Release creado exitosamente!" -ForegroundColor Green
    Write-Host "Archivo: $releaseZip" -ForegroundColor Cyan
    Write-Host "Tamaño: $([math]::Round($fileSize, 2)) MB" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Instrucciones de distribución:" -ForegroundColor Yellow
    Write-Host "1. Distribuir el archivo $releaseZip" -ForegroundColor White
    Write-Host "2. Los usuarios deben descomprimir en: arcadia-online\gamedata\AI\USER_AI" -ForegroundColor White
    Write-Host "3. Seguir las instrucciones en INSTALACION.md" -ForegroundColor White
} else {
    Write-Host "Error: No se pudo crear el archivo ZIP" -ForegroundColor Red
}
