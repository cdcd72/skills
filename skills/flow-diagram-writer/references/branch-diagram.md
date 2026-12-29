# 分支圖

用於版本控制的分支策略：誰從誰開出、合併回哪裡、哪些內容單向同步。

## 版面規則

- `viewBox` 寬 1000。左側 0–180 放分支名稱與用途，圖形從 x=190 開始。
- 每條分支一列水平線，列距 100–130。越穩定的分支越上面。
- 開分支與合併用同一條 path，轉角以 `Q` 畫圓角（半徑 30）。
- commit 節點是半徑 8 的圓；要強調的節點用 9。畫在所有線之後，才會蓋在線上。
- 事件說明放在節點上方 20px 或下方 30px，置中（`class="s c"`）。同一列相鄰說明的中心至少相距「較長說明的字數 × 13 + 10」。
- Git 的開分支與合併用實線；不經 git merge 的同步用虛線（`l sync`）加箭頭。
- 虛線穿過其他分支線是可接受的，但不要穿過節點或文字。
- 圖的最下方放圖例。

## 語意配色

| class | 用途 |
| --- | --- |
| `main` | 主線、彙整分支 |
| `ok` | 穩定、正式來源的分支 |
| `wip` | 草稿、功能等暫時性分支 |

## 範例

```svg
<svg viewBox="0 0 1000 370" role="img" aria-label="main、release 與 feature 分支的開分支、合併與同步關係">
<text class="t m tm" x="0" y="66">main</text><text class="s" x="0" y="86">整合所有版本</text>
<text class="t m to" x="0" y="176">release/1.x</text><text class="s" x="0" y="196">正式版本</text>
<text class="t m tw" x="0" y="276">feature/search</text><text class="s" x="0" y="296">開發中的功能</text>

<path class="l main" d="M190 70H980"/>
<path class="l ok" d="M250 70V150Q250 180 280 180H980"/>
<path class="l wip" d="M400 180V250Q400 280 430 280H590Q620 280 620 250V180"/>
<path class="l ok sync" marker-end="url(#arr-ok)" d="M760 180V80"/>

<circle class="d main" cx="250" cy="70" r="8"/><circle class="d main" cx="760" cy="70" r="8"/>
<circle class="d ok" cx="400" cy="180" r="8"/><circle class="d ok" cx="620" cy="180" r="9"/><circle class="d ok" cx="760" cy="180" r="8"/>
<circle class="d wip" cx="470" cy="280" r="8"/><circle class="d wip" cx="550" cy="280" r="8"/>

<text class="s c" x="250" y="48">開出版本分支</text><text class="s c" x="760" y="48">帶回修正</text>
<text class="s c" x="400" y="160">開分支</text><text class="s c" x="620" y="160">MR 合併</text><text class="s c" x="760" y="210">發版</text>
<text class="s c" x="470" y="310">開發</text><text class="s c" x="550" y="310">測試</text>

<path class="l" d="M190 345H230" style="stroke-width:3"/><text class="s" x="240" y="350">Git 開分支與合併</text>
<path class="l sync" d="M400 345H440"/><text class="s" x="450" y="350">腳本同步，不用 git merge</text>
</svg>
```
