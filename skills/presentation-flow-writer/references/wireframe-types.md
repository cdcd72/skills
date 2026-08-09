# 版型示意縮圖選型表

客戶確認版 HTML（見 `review-html-template.html`）每頁左側都有一張 16:9 的抽象縮圖，用途是讓客戶一眼看出「這頁大概怎麼排」。

**選型規則：讀流程檔該頁的「畫面安排」，對照下表關鍵字挑一個型。** 一頁只能挑一個型——縮圖表達的是版面主結構，不是把所有元素都畫進去。真的難以歸類時用 `wf-media`（示意圖）當保底，不要自創新型。

`.wf-caption` 一律填下表的「縮圖說明」欄，或改寫成更貼近該頁的短語（例如「三欄判斷準則卡片」），保持 12 字以內。

## 對照表

| 畫面安排出現這類描述 | 選用型別 | 縮圖說明 |
| --- | --- | --- |
| 大字、金句、單一結論、極簡、留白、標題頁、收尾頁 | `wf-hero` | 大字金句 |
| 左右對比、兩欄、A vs B、對比卡片、並列 | `wf-split` | 左右對比卡片 |
| 三欄、多張卡片、幾個選項並陳、分類卡片 | `wf-cards3` | 三欄卡片 |
| 比較表、表格、欄位對照、規格表 | `wf-table` | 比較表 |
| 流程、步驟、因果鏈、A → B → C、前後轉換 | `wf-flow` | 流程／因果鏈 |
| 架構、技術堆疊、分層、上下層關係 | `wf-stack` | 架構堆疊 |
| 情境示意圖、截圖、終端機畫面、插畫、照片 | `wf-media` | 情境示意圖 |
| 條列重點、清單（**警示型**，見下方說明） | `wf-bullets` | 標題＋條列 |

### 關於 `wf-bullets`

流程檔的畫面原則幾乎都會寫「避免滿版條列」。如果某頁的畫面安排真的只是條列，用這個型並保留 `.wf-flag` 警示標記——它的作用是讓客戶和你都看見「這頁還沒想好視覺表現」，是一個要回頭處理的訊號，不是可以安心使用的預設值。

如果整份簡報有兩頁以上被判成 `wf-bullets`，交付 HTML 時要主動向使用者指出這幾頁，問要不要回流程檔補強畫面安排。

## HTML 片段

每段直接貼進 `.wf-wrap` 裡，並改掉 `.wf-caption` 文字。

### wf-hero｜大字金句

```html
<div class="wf wf-hero">
  <div class="wf-bar"></div>
  <div class="wf-bar sub"></div>
</div>
<div class="wf-caption">大字金句</div>
```

### wf-split｜左右對比

```html
<div class="wf wf-split">
  <div class="wf-box">
    <div class="wf-bar strong w70"></div>
    <div class="wf-bar w85"></div>
  </div>
  <div class="wf-divider"></div>
  <div class="wf-box">
    <div class="wf-bar strong w70"></div>
    <div class="wf-bar w85"></div>
  </div>
</div>
<div class="wf-caption">左右對比卡片</div>
```

### wf-cards3｜三欄卡片

```html
<div class="wf wf-cards3">
  <div class="wf-box"><div class="wf-bar strong w85"></div><div class="wf-bar w70"></div></div>
  <div class="wf-box"><div class="wf-bar strong w85"></div><div class="wf-bar w70"></div></div>
  <div class="wf-box"><div class="wf-bar strong w85"></div><div class="wf-bar w70"></div></div>
</div>
<div class="wf-caption">三欄卡片</div>
```

### wf-table｜比較表

```html
<div class="wf wf-table">
  <div class="wf-tr head"><div class="wf-td"></div><div class="wf-td"></div><div class="wf-td"></div></div>
  <div class="wf-tr"><div class="wf-td"></div><div class="wf-td"></div><div class="wf-td"></div></div>
  <div class="wf-tr"><div class="wf-td"></div><div class="wf-td"></div><div class="wf-td"></div></div>
  <div class="wf-tr"><div class="wf-td"></div><div class="wf-td"></div><div class="wf-td"></div></div>
</div>
<div class="wf-caption">比較表</div>
```

### wf-flow｜流程／因果鏈

```html
<div class="wf wf-flow">
  <div class="wf-box"><div class="wf-bar w85"></div></div>
  <span class="wf-arrow">→</span>
  <div class="wf-box"><div class="wf-bar w85"></div></div>
  <span class="wf-arrow">→</span>
  <div class="wf-box"><div class="wf-bar w85"></div></div>
</div>
<div class="wf-caption">因果鏈拆解</div>
```

### wf-stack｜架構堆疊

```html
<div class="wf wf-stack">
  <div class="wf-layer"></div>
  <div class="wf-layer fill"></div>
  <div class="wf-layer"></div>
</div>
<div class="wf-caption">架構堆疊</div>
```

### wf-media｜情境示意圖／截圖

```html
<div class="wf wf-media">
  <div class="wf-frame"></div>
</div>
<div class="wf-caption">情境示意圖</div>
```

雙畫面對照（例如「同一份檔案在兩個終端機」）可以放兩個 `.wf-frame`：

```html
<div class="wf wf-media">
  <div class="wf-frame"></div>
  <div class="wf-frame"></div>
</div>
<div class="wf-caption">雙畫面對照</div>
```

### wf-bullets｜標題＋條列（警示型）

```html
<div class="wf wf-bullets">
  <div class="wf-bar title"></div>
  <div class="wf-bar w85"></div>
  <div class="wf-bar w70"></div>
  <div class="wf-bar w85"></div>
  <div class="wf-bar w55"></div>
</div>
<div class="wf-caption">標題＋條列</div>
<span class="wf-flag">⚠ 這頁的視覺表現尚待補強</span>
```
