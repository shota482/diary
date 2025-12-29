
$diaryBase = "D:\OneDrive - Kyushu Institute Of Technolgy\master\personal\diary_game_app\Diary"
$template = Join-Path $diaryBase "0-diary_template.md"

$editorPath = "C:\Users\syota05\AppData\Local\Programs\Microsoft VS Code\Code.exe"
# ===== 今日の日記を開く =====
$date = Get-Date -Format "yyyy-MM-dd"
$todayDiary = Join-Path $diaryBase "$date.md"
write-Host "Today diary path: [$todayDiary]"
if (-not (Test-Path $todayDiary)) {
    Copy-Item $template $todayDiary
    Write-Host "Created today's diary from template."
} else {
    Write-Host "Today's diary already exists."
}
& "$editorPath" "$todayDiary"