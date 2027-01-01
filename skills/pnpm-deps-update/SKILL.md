---
name: pnpm-deps-update
description: 升級 pnpm 專案的相依套件並做安全性審查，包含驗證、退回不相容版本、處理 pnpm audit 告警與記錄暫緩項目。使用者提到「升級套件」「更新相依」「npm-check-updates」「pnpm audit」「安全性審查」時使用；不包含 commit、push 或建立 Pull Request。
---

# pnpm Deps Update

## 目的

升級相依套件並處理安全告警，讓結果可驗證，無法處理的項目有紀錄可追。

## 適用時機

- 定期升級 pnpm 專案的相依套件
- 檢查或處理 `pnpm audit` 告警
- 只要求評估時，做到步驟 4 即停止，不改專案檔案

## 流程

1. 讀取限制。若存在 `docs/dependency-notes.md`，先讀；逐條檢查解除條件是否已成立。
2. 建立基準。確認工作區狀態，依 `package.json` 實際提供的 script 執行型別檢查、lint、測試、建置，再執行 `pnpm audit` 與 `pnpm audit deprecations`。

3. 列出可升級項目，依 patch、minor、major 分類。

   ```pwsh
   npx --yes npm-check-updates --format group
   ```

4. 在暫存目錄的 clone 上試升並跑同一組驗證。哪個套件造成失敗，就找出可通過的版本。注意 peer 範圍與剛發布的版本（`minimumReleaseAge`）。
5. 套用到專案。不修改專案的升級 script；先全部升級，再把受限制的套件調回原版本，然後 `pnpm install`。用 `pnpm list` 確認受限套件的實際安裝版本。
6. 處理安全告警（見下節）。
7. 重跑全部驗證與 `pnpm audit`，和基準比較。新增的警告也要回報。
8. 更新 `docs/dependency-notes.md`：新增限制與暫緩項目、刪除已解除的項目、更新檢查日期。沒有任何項目且檔案不存在時，不必建立。
9. 回報升了什麼、擋下什麼與原因、剩餘告警、沒有驗證到的部分（例如畫面）。

## 安全告警處理

先用 `pnpm why <套件>` 找出來源，再依情況處理：

| 情況 | 處理方式 |
| --- | --- |
| 版本範圍內有修正版 | `pnpm update <套件> --depth Infinity` |
| 直接相依升 major 才能修正 | 說明影響，由使用者決定 |
| 上游鎖定版本 | 預設不加 `overrides`，記為暫緩 |
| 尚無修正版 | 記為暫緩 |

暫緩項目要記下套件、告警編號、原因、實際風險（執行期或僅開發流程、是否會接觸外部輸入）、解除條件。

## 紀錄格式

`docs/dependency-notes.md` 只保留目前仍有效的項目，分成兩張表：

- 版本限制：套件、維持版本、原因、解除條件
- 暫緩的安全告警：套件、告警、原因、實際風險、解除條件

## 限制

- 不要 commit、push 或建立 Pull Request
- 不要使用 `pnpm audit --fix`（可能寫入 `overrides`）
- 未經使用者同意，不新增 `overrides` 或新的相依套件
- 驗證失敗時不要宣稱完成
