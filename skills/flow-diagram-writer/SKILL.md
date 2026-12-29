---
name: flow-diagram-writer
description: 將分支策略、處理流程或跨角色分工整理成一頁自足的 HTML 說明文件（手寫 inline SVG、支援深色模式）。使用者要求畫分支圖、橫向流程、泳道式流程，或想把流程做成給他人閱讀的圖文說明頁時使用。不用於數據圖表、UI 設計稿或只需在對話中回答的簡單說明。
---

# 流程圖說明頁

產出一個自足的 `.html` 檔：沒有外部資源、沒有 JavaScript，用瀏覽器直接開啟。

## 流程

1. **確認內容**：從對話、文件或程式碼取得步驟、角色、分支與例外路徑。查不到的部分詢問使用者，不自行編造。
2. **選圖型**，只讀需要的參考檔：

   | 要表達的重點 | 圖型 | 參考檔 |
   | --- | --- | --- |
   | 分支從哪開、併到哪、如何同步 | 分支圖 | `references/branch-diagram.md` |
   | 內容由左到右逐站處理 | 橫向流程 | `references/horizontal-flow.md` |
   | 多個角色或系統分工、有先後順序 | 泳道式流程 | `references/swimlane-flow.md` |

   比較項目、特殊情況處理方式這類內容用表格，不畫圖。
3. **套範本**：複製 `assets/template.html`，樣式與箭頭定義原樣保留，填入標題、導言與章節。
4. **畫圖**：依參考檔的版面規則與範例撰寫 SVG。範例只示範畫法，內容換成實際情境。
5. **截圖檢查**（見下節），有問題就修正後重拍。
6. **交付**：回報檔案路徑。使用者沒指定位置時，存到專案的 `docs/{主題}.html`。需要 PDF 時，使用者可用瀏覽器列印（Ctrl+P，macOS 為 ⌘P）另存；頁面上不加列印按鈕。

## 寫作原則

- 一個章節只講一件事：標題 → 一到兩句結論 → 圖或表 → 補充條列。
- 圖上只放名稱與一行短說明，理由與細節寫在圖下方。
- 一張圖約 15 個節點以內。超過或連線大量交叉時，拆成總覽圖與細部圖。
- 每個 `<svg>` 加 `role="img"` 與描述內容的 `aria-label`。
- 顏色只用範本的語意 class，不寫死色碼，深色模式才會正確。顏色之外要同時有文字或線型區別。
- 繁體中文使用台灣慣用詞彙。

## 截圖檢查

SVG 座標是手算的，交付前一定要看過實際畫面。用當下環境可用的方式截圖，有內建瀏覽器或瀏覽器工具時可直接使用；沒有的話，任何 Chromium 系瀏覽器（Edge、Chrome、Chromium）的 headless 模式都可以，參數在各作業系統相同：

```
<瀏覽器> --headless --disable-gpu --user-data-dir=<暫存目錄> --screenshot=<輸出.png> --window-size=1100,2000 <頁面的 file:// URL>
```

| 作業系統 | 瀏覽器執行檔常見位置 |
| --- | --- |
| Windows | `%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe`、`%ProgramFiles%\Google\Chrome\Application\chrome.exe` |
| macOS | `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome`、`/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge` |
| Linux | `PATH` 中的 `google-chrome`、`chromium`、`chromium-browser`、`microsoft-edge` |

- Windows 的瀏覽器是 GUI 程式，需等它結束再讀圖，例如 PowerShell 在指令後接 `| Out-Null`。
- 頁面比視窗高時，加大 `--window-size` 的高度。
- 淺色與深色都要拍。瀏覽器可能沿用系統主題，因此各存一份暫時副本，把 `@media screen and (prefers-color-scheme:dark)` 分別換成 `@media not all`（淺色）與 `@media all`（深色）後拍攝。
- 沒有可用的截圖方式時，告知使用者「版面未經目視檢查」。

讀取截圖，逐項確認：

- 文字沒有超出節點或圖的邊界。
- 文字沒有互相重疊，也沒有被連線劃過。
- 連線沒有穿過節點，箭頭指向正確的節點邊緣。
- 深色模式下文字與線條清楚可讀。

## 列印與 PDF

範本的 `@media print` 會固定淺色、把圖縮到頁寬，並避免圖與表格列被分頁切開，保留即可。

使用者要求交付 PDF 時，沿用截圖檢查的瀏覽器執行檔產出，再讀取 PDF 檢查有沒有裁切、跨頁切割與過小的文字：

```
<瀏覽器> --headless --disable-gpu --user-data-dir=<暫存目錄> --no-pdf-header-footer --print-to-pdf=<輸出.pdf> <頁面的 file:// URL>
```

圖在 A4 直向會縮到約七成。節點多、小字難以閱讀時，建議使用者改用橫向列印，或把圖拆成多張。
