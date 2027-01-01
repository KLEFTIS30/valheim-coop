# install.ps1 — установка Valheim 1.0.32 + модов (коворк-сборка)
# Запуск одной командой:
#   powershell -NoProfile -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/KLEFTIS30/valheim-coop/main/install.ps1 | iex"
$ErrorActionPreference = 'Stop'
$repo = 'KLEFTIS30/valheim-coop'
$dest = 'D:\Valheim'
if (-not (Test-Path 'D:\')) { $dest = 'C:\Valheim' }
$chunkDir = "$env:TEMP\valheim-dl"
New-Item -ItemType Directory $chunkDir -Force | Out-Null

Write-Host '=== Valheim 1.0.32 + моды: загрузка с GitHub ===' -ForegroundColor Cyan
$rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'valheim-install' }
$parts = @($rel.assets | Where-Object { $_.name -like 'valheim-game.zip.*' } | Sort-Object name)
if ($parts.Count -eq 0) { throw 'В релизе нет частей архива' }
Write-Host ("Частей архива: {0}" -f $parts.Count)

$zip = "$chunkDir\valheim-game.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }
$out = [System.IO.File]::Create($zip)
foreach ($p in $parts) {
  $tmp = "$chunkDir\$($p.name)"
  if (-not (Test-Path $tmp) -or (Get-Item $tmp).Length -ne $p.size) {
    Write-Host ("Скачиваю {0} ({1} ГБ)..." -f $p.name, [math]::Round($p.size / 1GB, 2))
    Invoke-WebRequest $p.browser_download_url -OutFile $tmp -UseBasicParsing
  }
  $in = [System.IO.File]::OpenRead($tmp); $in.CopyTo($out); $in.Close()
}
$out.Close()

Write-Host "Распаковываю в $dest ..." -ForegroundColor Cyan
New-Item -ItemType Directory $dest -Force | Out-Null
tar -xf $zip -C $dest
if ($LASTEXITCODE -ne 0) { throw "tar вернул $LASTEXITCODE" }

$ws = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath('Desktop')
$lnk = $ws.CreateShortcut("$desktop\Valheim.lnk")
$lnk.TargetPath = "$dest\valheim.exe"
$lnk.WorkingDirectory = $dest
$lnk.IconLocation = "$dest\valheim.exe,0"
$lnk.Description = 'Valheim 1.0.32 + моды (коворк-сборка)'
$lnk.Save()

Write-Host ''
Write-Host '=== Готово! ===' -ForegroundColor Green
Write-Host "Игра:      $dest\valheim.exe"
Write-Host "Ярлык:     $desktop\Valheim.lnk"
Write-Host 'Моды:      BepInEx\plugins (Valheim+, PlanBuild, Wizardry, PlantEverything, CraftFromContainers, MiniMap, Crosshair)'
Write-Host 'Сохранения: %USERPROFILE%\AppData\LocalLow\IronGate\Valheim'
Write-Host 'Кооп: хост — «Начать игру» + галка «Запустить сервер»; друзья — «Присоединиться к игре» по IP (порты 2456-2457 UDP)'
