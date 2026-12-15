# 低流量 4K60 實驗版

## 預覽版 3 · 自適應傳輸

[下載預覽版 3 的 Sunshine 與 Moonlight（Windows x64）](https://github.com/balla0603/moonlight-qt/releases/tag/v0.3.0-4k60-preview)。兩端都更新後，依下方說明啟用。兩個 ZIP 均未簽章，SHA-256 請見發行頁。

使用本版控制端與支援自適應傳輸的 [Sunshine 實驗分支](https://github.com/balla0603/Sunshine/blob/low-bandwidth-4k60/LOW_BANDWIDTH.md) 配對。在「基本設定」將「低流量模式（實驗性）」設為遊戲後重新連線。維持原生 3840 × 2160、60 FPS 請求與 HEVC 解碼，不增加 AI 重建負擔。

控制端以既有連線 Ping 的四個位元組回報完整影格和異常狀況。雙端協商 `adaptiveFecV1` 成功時，主機會依健康時間選擇一般、平衡和省流量三段。出現修復、回報停滯、延遲增高或排隊後會回到原保護。舊版客戶端、舊版主機和桌面模式維持既有流程。

- 在主機日誌找 `adaptive FEC v1 1`。開啟 debug 後，觀察 `adaptive level` 和 `Low-bandwidth NVENC target`。
- 觀看實際流量節省時，在主機設定 `adaptive_game_boost = disabled`，固定相同編碼上限再比較。預設可把部分餘量分配給畫質，從 2708 逐步提高至最多 3100 kbps，故實際流量不一定下降。
- 建議測試靜止、快速旋轉、網路惡化和恢復四段。按 Ctrl+Alt+Shift+S 核對幀率、網路掉幀和解碼時間。5 Mbps 是目標，無法保證每個時間窗都在上限內。

## 預覽版 2 下載與啟動

[兩端 Windows x64 可攜版與 SHA-256](https://github.com/balla0603/moonlight-qt/releases/tag/v0.2.0-4k60-preview) 放在同一個 GitHub Release。請下載以 `Sunshine-` 及 `Moonlight-` 開頭的兩個 ZIP。兩個程式都未簽章。控制端已包含指定的 common-c，不需另裝。

1. 主機先結束原本執行中的 Sunshine，避免連接埠衝突。將主機 ZIP 解壓縮到新的可寫入目錄，執行 `Sunshine/sunshine.exe`，使用預設連接埠時在同一台電腦開啟 `https://localhost:47990`。此包沒有系統匣圖示，請保留主機程式運行。
2. 筆電解壓縮 Moonlight ZIP，啟動 `Moonlight.exe`，與主機配對。選「基本設定」的「低流量模式（實驗性）」，切換桌面或遊戲後重新連線。兩種模式都要求原生 4K 擷取。
3. 此版使用 [Sunshine e6f5138](https://github.com/balla0603/Sunshine/commit/e6f51381a075d4e4f601878b336abfd275f4e3ae) 及 [Moonlight f6f2e7b](https://github.com/balla0603/moonlight-qt/commit/f6f2e7bd1b183e84da4ecaf64d9c099cba70e803)。Windows x64 已完成編譯、ZIP 校驗、相依檔檢查及命令列啟動測試。主機版本字串為 `0.0.0-e6f5138-dirty`，建置器偵測到工作樹差異，發布檔以 SHA-256 核對。尚未驗證實機配對、持續 60 FPS、5 Mbps 峰值或按鍵到畫面的延遲。

## 從原始碼開始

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

## 遊戲延遲

「降低遊戲顯示延遲」只在低流量遊戲模式生效，預設開啟。連線時暫停垂直同步與影格調步，可能發生撕裂。若在 60 Hz 螢幕上看見明顯撕裂，可取消勾選後重連。原本儲存的選項不變。這個開關只控制顯示端，主機排程另由 Sunshine 的 `low_latency_game` 控制。

本版鎖定 [common-c 670f29a](https://github.com/balla0603/moonlight-common-c/commit/670f29a6f4413d11452c7fb9cd805d0db71c07ac)。連接 Sunshine 且使用遊戲模式時，若滑鼠移動後緊接點擊或鍵盤事件，省去該次最多 1 ms 的主動合併等待，保留事件順序。連續移動仍合併傳送。這項變更不會消除行動網路的往返延遲。

## Windows x64 建置

本分支的 [Windows 建置紀錄](https://github.com/balla0603/moonlight-qt/actions?query=branch%3Alow-bandwidth-4k60) 包含兩個獨立工作。Moonlight 使用觸發建置的提交與鎖定的 common-c 子模組，主機使用 [Sunshine e6f5138](https://github.com/balla0603/Sunshine/commit/e6f51381a075d4e4f601878b336abfd275f4e3ae)。每次執行只提供成功完成的可攜式 ZIP，沒有自動安裝或部署。工作流程產物保留 14 天，下載需登入 GitHub。Windows 測試檔未經程式碼簽章。

使用新的遞迴 Git 工作目錄，置於不含空格的短路徑。先依上游要求備妥 MSVC、Windows SDK、Qt MSVC x64、Git 和 7-Zip。在已加入 Qt 的 PowerShell 中，於專案根目錄執行下列命令。

```powershell
.\tools\low_bandwidth\build-moonlight-x64.ps1
```

腳本會執行上游相依套件安裝與打包流程，成功後列出可攜式 ZIP 的 SHA-256。建置相依版本可參考 [Windows x64 範例](tools/low_bandwidth/moonlight-windows-x64.yml)。完整編譯與實機結果應以各版 Release 或 CI 紀錄為準。

測試時固定相同場景和畫面更新率，比較選項開關前後的網路延遲、解碼時間、渲染幀率及掉幀比例。要量操作到畫面變化的時間，可以高速攝影同時拍按鍵與螢幕，重複測量並比較中位數和第 95 百分位。不要把 RTT 或解碼時間單獨當作總延遲。
