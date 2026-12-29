#Requires -Version 7
# 讀取本機 Claude Code session 紀錄（唯讀），輸出統計摘要與訊息抽樣。
param(
  [Nullable[datetime]]$Since,
  [Nullable[datetime]]$Until,
  [string]$Project,                 # 專案資料夾名稱的部分字串
  [string]$OutDir = (Join-Path ([IO.Path]::GetTempPath()) 'claude-session-analysis'),
  [int]$SampleSize = 250,
  [string]$Root = (Join-Path $HOME '.claude\projects')
)
New-Item -ItemType Directory -Force $OutDir | Out-Null
$tools=@{}; $models=@{}; $cmds=@{}; $skills=@{}; $hours=@{}; $days=@{}
$sessions=[System.Collections.Generic.List[object]]::new()
$prompts=[System.Collections.Generic.List[object]]::new()
$interrupt=0; $reject=0
function Add-Count($h,$k){ if($k){ $h[$k]=1+$h[$k] } }

foreach($f in Get-ChildItem $Root -Recurse -Filter *.jsonl -File | Where-Object FullName -notmatch '[\\/]subagents[\\/]'){
  $proj = [IO.Path]::GetRelativePath($Root,$f.FullName).Split([IO.Path]::DirectorySeparatorChar)[0]
  if($Project -and $proj -notlike "*$Project*"){ continue }
  $n=0; $first=$null; $last=$null
  foreach($line in [IO.File]::ReadLines($f.FullName)){
    try { $j = $line | ConvertFrom-Json -ErrorAction Stop } catch { continue }
    if(-not $j.timestamp){ continue }
    $t=([datetime]$j.timestamp).ToLocalTime()
    if(($Since -and $t -lt $Since) -or ($Until -and $t -ge $Until.AddDays(1))){ continue }
    if(-not $first){$first=$t}; $last=$t
    if($j.type -eq 'assistant'){
      Add-Count $models $j.message.model
      foreach($c in $j.message.content){
        if($c.type -eq 'tool_use'){ Add-Count $tools $c.name; if($c.name -eq 'Skill'){ Add-Count $skills $c.input.skill } }
      }
    }
    if($j.type -ne 'user' -or $j.isMeta -or $j.isSidechain -or $j.isCompactSummary){ continue }
    $c=$j.message.content
    if($c -is [string]){ $text=$c } else {
      foreach($r in $c){ if($r.type -eq 'tool_result' -and "$($r.content)" -match "user doesn't want to proceed"){ $reject++ } }
      $text = ($c | Where-Object type -eq 'text' | ForEach-Object text) -join ' '
    }
    if(-not $text){ continue }
    if($text -match '^\[Request interrupted'){ $interrupt++; continue }
    if($text -match '<command-name>/?([^<]+)</command-name>'){
      $name=$Matches[1]; Add-Count $cmds $name
      if($text -notmatch '(?s)<command-args>(.+?)</command-args>'){ continue }
      $text="/$name $($Matches[1])"
    }
    elseif($text -match '^\s*<(local-command|task-notification|system-reminder|bash-)'){ continue }
    $n++; Add-Count $hours $t.ToString('HH'); Add-Count $days "$($t.DayOfWeek)"
    $s = $text -replace '\s+',' '
    $s = $s -replace '(?i)(glpat-|sk-|ghp_|github_pat_|eyJ)[\w.-]{8,}','***' `
            -replace '(?i)(password|pwd|token|secret|密碼)(["'']?\s*[:=：]\s*)[^\s;,"'']+','$1$2***'
    $len=$s.Length; if($len -gt 200){ $s=$s.Substring(0,200)+'…' }
    $prompts.Add([pscustomobject]@{Time=$t;Project=$proj;Session=$f.BaseName.Substring(0,[Math]::Min(8,$f.BaseName.Length));Length=$len;Text=$s})
  }
  if($n){ $sessions.Add([pscustomobject]@{Project=$proj;Turns=$n;Start=$first;End=$last}) }
}

if(-not $prompts.Count){ "沒有符合條件的訊息（Root=$Root）"; return }
$sorted=@($prompts | Sort-Object Time)
$sorted | Export-Csv (Join-Path $OutDir 'prompts.csv') -Encoding utf8

"## 總覽"
"範圍: $($sorted[0].Time.ToString('yyyy-MM-dd')) ~ $($sorted[-1].Time.ToString('yyyy-MM-dd'))"
"sessions=$($sessions.Count) prompts=$($prompts.Count) interrupts=$interrupt rejects=$reject"
$turns=@($sessions.Turns | Sort-Object); $len=@($prompts.Length | Sort-Object)
"每個 session 訊息數: 中位數=$($turns[[int][Math]::Floor($turns.Count/2)]) 最大=$($turns[-1]) 只有1則=$(@($turns -eq 1).Count) 超過20則=$(@($turns -gt 20).Count)"
"訊息字數: 中位數=$($len[[int][Math]::Floor($len.Count/2)]) 少於20字=$(@($len -lt 20).Count) 超過300字=$(@($len -gt 300).Count)"
"## 專案"
$sessions | Group-Object Project | Sort-Object Count -Descending | ForEach-Object { "$($_.Name): sessions=$($_.Count) prompts=$(($_.Group | Measure-Object Turns -Sum).Sum)" }
$groups = [ordered]@{工具=$tools;Skill=$skills;指令=$cmds;模型=$models;時段=$hours;星期=$days}
foreach($p in $groups.GetEnumerator()){
  "## $($p.Key)"
  ($p.Value.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 20 | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join ', '
}
"## 各 session 第一則訊息"
$sorted | Group-Object Session | ForEach-Object { $x=$_.Group[0].Text; $x.Substring(0,[Math]::Min(90,$x.Length)) } | Select-Object -Last 100
"## 平均抽樣"
$step=[Math]::Max(1,[int][Math]::Ceiling($sorted.Count/$SampleSize))
for($i=0;$i -lt $sorted.Count;$i+=$step){ $x=$sorted[$i].Text; $x.Substring(0,[Math]::Min(90,$x.Length)) }
"## 明細檔: $(Join-Path $OutDir 'prompts.csv')"
