# ===== 設定 =====
$riotPath = "C:\Riot Games\Riot Client\RiotClientServices.exe"
$riotArgs = "--launch-product=valorant --launch-patchline=live"

$diaryBase = "D:\OneDrive - Kyushu Institute Of Technolgy\master\personal\diary_game_app\Diary"
$template = Join-Path $diaryBase "0-diary_template.md"

$editorPath = "C:\Users\syota05\AppData\Local\Programs\Microsoft VS Code\Code.exe"


# ===== ゲーム起動 =====
$date = Get-Date -Format "yyyy-MM-dd"
$todayDiary = Join-Path $diaryBase "$date.md"
write-Host "Today diary path: [$todayDiary]"
if (-not (Test-Path $todayDiary)) {
    Copy-Item $template $todayDiary
    Write-Host "Created today's diary from template."
} else {
    Write-Host "Today's diary already exists."
}
Start-Process $riotPath $riotArgs

Write-Host "game start"

# ===== VALORANT 本体が起動するまで待つ =====
do {
    Start-Sleep 5
    $game = Get-Process "VALORANT-Win64-Shipping" -ErrorAction SilentlyContinue
} until ($game)

# ===== ゲーム終了待ち =====
Wait-Process -Id $game.Id

Write-Host "game finish, lets write diary"
# ===== 日記を開く =====
& "$editorPath" "$todayDiary"