# 泳道式流程

用於多個角色或系統分工的流程：直欄是角色，由上往下是時間順序。

## 版面規則

- `viewBox` 寬 1000。欄位中心固定如下：

  | 欄數 | 欄中心 x | 節點寬 |
  | --- | --- | --- |
  | 3 | 150、500、850 | 280 |
  | 4 | 116.5、374.5、632.5、883.5 | 225 |

- 欄標題在 y=28（`t c`），下方 y=42 畫一條 `rule` 分隔線。
- 節點高 64，列距 110。第一列 y=60，第 n 列 y = 60 + 110 × (n − 1)。
- 步驟標題加 ①②③ 編號；同時進行的步驟用相同編號。例外節點不編號。
- 小字寬度估算（字數 × 13）需小於節點寬度減 16，超過就精簡文字。
- 連線只走水平與垂直。同欄往下走直線；跨欄先水平再垂直。
- 跨欄連線的轉折不可穿過中間的節點；會穿過時改走節點之間的列距空隙。
- 失敗與退回路徑用 `l bad` 加 `arr-stop`，與正常路徑走不同側。

## 語意配色

節點的 `main`、`ok`、`wip`、`stop` 用法同 [橫向流程](horizontal-flow.md)。同一頁的顏色意義要一致。

## 範例

```svg
<svg viewBox="0 0 1000 476" role="img" aria-label="申請人、系統與主管之間的請假申請流程">
<text class="t c" x="150" y="28">申請人</text><text class="t c" x="500" y="28">系統</text><text class="t c" x="850" y="28">主管</text>
<path class="rule" d="M0 42H1000"/>

<rect class="b" x="10" y="60" width="280" height="64" rx="6"/><text class="t c" x="150" y="87">① 送出申請</text><text class="s c" x="150" y="109">填寫假別與日期</text>
<rect class="b wip" x="360" y="60" width="280" height="64" rx="6"/><text class="t c" x="500" y="87">② 檢查餘額</text><text class="s c" x="500" y="109">確認可請天數</text>
<rect class="b stop" x="710" y="60" width="280" height="64" rx="6"/><text class="t c tx" x="850" y="87">停止</text><text class="s c" x="850" y="109">餘額不足，通知申請人</text>
<rect class="b main" x="360" y="170" width="280" height="64" rx="6"/><text class="t c" x="500" y="197">③ 建立簽核單</text><text class="s c" x="500" y="219">通知直屬主管</text>
<rect class="b" x="710" y="280" width="280" height="64" rx="6"/><text class="t c" x="850" y="307">④ 簽核</text><text class="s c" x="850" y="329">核准或駁回</text>
<rect class="b ok" x="360" y="390" width="280" height="64" rx="6"/><text class="t c to" x="500" y="417">⑤ 寫入出勤紀錄</text><text class="s c" x="500" y="439">扣除餘額</text>

<path class="l" marker-end="url(#arr)" d="M290 92H358"/>
<path class="l bad" marker-end="url(#arr-stop)" d="M640 92H708"/>
<path class="l" marker-end="url(#arr)" d="M500 124V168"/>
<path class="l" marker-end="url(#arr)" d="M640 202H850V278"/>
<path class="l" marker-end="url(#arr)" d="M850 344V422H642"/>
<path class="l bad" marker-end="url(#arr-stop)" d="M710 312H150V126"/>

<text class="s tx c" x="674" y="82">不足</text><text class="s" x="510" y="151">足夠</text>
<text class="s c" x="746" y="412">核准</text><text class="s tx c" x="430" y="302">駁回：修改後重新送出</text>
</svg>
```
