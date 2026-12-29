# 橫向流程

用於資料或文件由左到右逐站處理，可含分流與退回。步驟依角色分工時改用 [泳道式流程](swimlane-flow.md)。

## 版面規則

- `viewBox` 寬 1000。一列最多 4 個節點；超過就折到下一列。
- 節點為 `rect rx="6"`，高 58–68，內含粗體標題（`t c`）與一行小字（`s c`），都以節點中心對齊。
- 節點間距至少 36，才容得下箭頭。
- 標題文字寬度估算：中文字數 × 15；小字：字數 × 13。需小於節點寬度減 16。
- 連線只走水平與垂直（`M H V`），終點停在節點邊緣外 2px。
- 分流時從同一個轉折點岔出；匯合時各自進入不同高度。
- 退回或失敗路徑用 `l bad` 加 `arr-stop`，走在節點下方的空白處。
- 連線上的標籤放在線的上方 8px 或右側 10px，不壓線。

## 語意配色

| class | 用途 |
| --- | --- |
| （只用 `b`） | 一般步驟 |
| `b main` | 彙整點、主要系統 |
| `b ok` | 完成、通過的結果 |
| `b wip` | 處理中、草稿 |
| `b stop` | 停止、例外 |

## 範例

```svg
<svg viewBox="0 0 1000 240" role="img" aria-label="文件送出後經過檢查與審查，通過後發布，未通過則退回修改">
<rect class="b" x="6" y="30" width="210" height="66" rx="6"/><text class="t c" x="111" y="58">撰寫文件</text><text class="s c" x="111" y="80">依範本填寫</text>
<rect class="b wip" x="266" y="30" width="210" height="66" rx="6"/><text class="t c" x="371" y="58">自動檢查</text><text class="s c" x="371" y="80">格式與連結</text>
<rect class="b wip" x="526" y="30" width="210" height="66" rx="6"/><text class="t c" x="631" y="58">人工審查</text><text class="s c" x="631" y="80">確認內容正確</text>
<rect class="b ok" x="786" y="30" width="208" height="66" rx="6"/><text class="t c to" x="890" y="58">發布</text><text class="s c" x="890" y="80">通知訂閱者</text>
<rect class="b stop" x="526" y="160" width="210" height="66" rx="6"/><text class="t c tx" x="631" y="188">退回修改</text><text class="s c" x="631" y="210">附上問題清單</text>

<path class="l" marker-end="url(#arr)" d="M216 63H264"/>
<path class="l" marker-end="url(#arr)" d="M476 63H524"/>
<path class="l" marker-end="url(#arr)" d="M736 63H784"/>
<path class="l bad" marker-end="url(#arr-stop)" d="M631 96V158"/>
<path class="l bad" marker-end="url(#arr-stop)" d="M526 193H111V98"/>

<text class="s c" x="760" y="53">通過</text><text class="s tx" x="641" y="132">未通過</text>
<text class="s tx c" x="318" y="184">修正後重新送出</text>
</svg>
```
