# 低流量 4K60 實驗版

搭配 [Sunshine 的同名分支](https://github.com/balla0603/Sunshine/tree/low-bandwidth-4k60) 使用。請用 Git 取得本分支及指定版本的子模組，GitHub 的原始碼 ZIP 不包含子模組內容。

```powershell
git clone --branch low-bandwidth-4k60 --recurse-submodules https://github.com/balla0603/moonlight-qt.git
```

依主專案的建置說明編譯。主機顯示器、遊戲算圖解析度和接收端顯示器都要設定為 3840 × 2160，更新率至少 60 Hz。請先確認接收端可硬體解碼 HEVC。

在「基本設定」中選擇「低流量模式（實驗性）」，重新開始串流。

| 選項 | 行為 |
| --- | --- |
| 關閉 | 預設值，沿用原本的串流設定。 |
| 桌面 | 原生 4K 輸出，更新上限 60 FPS。搭配修改過的主機，靜止時逐步減少重複幀。 |
| 遊戲 | 要求 3840 × 2160、60 FPS，維持原本的擷取節奏。主機嘗試依網路狀態調整編碼碼率。 |

兩種模式都要求 HEVC SDR 4:2:0、立體聲和 4000 kbps 的協商值。此選項會記住，開啟期間優先於一般串流參數，包含命令列傳入的影像及音訊設定。關閉即可恢復。原版 Sunshine 可能忽略擴充協商，請查主機日誌是否出現 `Low-bandwidth profile`。

5 Mbps 是含傳輸開銷的實驗目標。關鍵幀、糾錯、其他應用與網路隧道均可能造成超量。4K60 表示串流尺寸和要求的幀率，無法保證實際幀率、畫面細節或網路品質。使用 Windows 串流時，按 Ctrl+Alt+Shift+S 查看實際解碼及掉幀統計。
