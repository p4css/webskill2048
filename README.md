# Web Skills 2048

Web Skills 2048 是一組支援 Codex 與 Claude Code 的網頁敘事技能。每個技能都有 `SKILL.md`，提供何時使用、實作步驟與檢查重點，並附上可重用的範例程式、素材或圖資。三個技能可依專案需求個別使用。

## 用 ChatGPT 桌面 App 安裝

在 ChatGPT 桌面 App 切換到 **Codex**，開啟本機對話，再貼上以下提示詞。整個流程可在 App 內完成。

```text
請幫我從以下 GitHub repository 安裝 Web Skills 2048 的三個技能，讓這台電腦上的各個 Codex 專案都能使用。請保留共用素材和臺灣地圖圖資，完成後確認三個技能都能被 Codex 找到。
https://github.com/p4css/webskill2048
```

安裝後可在 Codex 輸入 `$large-image-scroll` 試用大圖捲動技能。

## 一行指令安裝

在 macOS、Linux 或 WSL 中，從**要使用技能的專案根目錄**執行對應指令。需要 `curl` 與 Git，指令會下載並執行本 repository 的 [安裝腳本](install.sh)。

**Codex**

```sh
webskills_installer="$(curl -fsSL https://raw.githubusercontent.com/p4css/webskill2048/main/install.sh)" && sh -c "$webskills_installer" webskills-install codex
```

**Claude Code**

```sh
webskills_installer="$(curl -fsSL https://raw.githubusercontent.com/p4css/webskill2048/main/install.sh)" && sh -c "$webskills_installer" webskills-install claude
```

預設只安裝到目前專案。若要在同一台電腦的所有專案使用，在指令最後加上 `--user`。

| 工具 | 專案安裝 | 個人安裝 |
| --- | --- | --- |
| Codex | `.agents/skills/webskill2048/` | `~/.agents/skills/webskill2048/` |
| Claude Code | `.claude/webskill2048/`，三個技能連結於 `.claude/skills/` | `~/.claude/webskill2048/`，三個技能連結於 `~/.claude/skills/` |

保留完整的套件目錄，讓範例能透過相對路徑讀取共用素材和圖資。 [Codex 技能目錄](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) · [Claude Code 技能目錄](https://code.claude.com/docs/en/skills#choose-where-skills-load)

### 先下載再安裝

也可先將 [原始碼](https://github.com/p4css/webskill2048) 下載成 ZIP 並解壓縮，或用 `git clone` 取得原始碼。檢視 `install.sh` 後，從要使用技能的專案根目錄執行下列指令，並換成下載位置的實際路徑。

```sh
sh /path/to/webskill2048/install.sh codex
sh /path/to/webskill2048/install.sh claude
```

依使用的工具擇一執行。這種方式直接使用本機下載的檔案。

## 套件內容與使用方式

在專案中開啟 Codex 或 Claude Code。Codex 可從技能選單選取技能，或用 `$技能名稱` 叫用。Claude Code 可輸入 `/技能名稱`，後面接上任務說明。若已開啟的工作階段沒出現新技能，重新開啟該工作階段。

| 技能 | 用途與隨附資源 | Codex | Claude Code |
| --- | --- | --- | --- |
| [大圖多方向捲動](skills/large-image-scroll/SKILL.md) | 把垂直捲動進度轉成 SVG 鏡頭路徑，沿大圖或 DOM 場景橫移、直移與斜移。附鏡頭控制程式與河岸街區示意圖。 | `$large-image-scroll` | `/large-image-scroll` |
| [臺灣行政區面域地圖](skills/taiwan-area-map/SKILL.md) | 用行政區代碼串接報導資料，逐層瀏覽行政區，或讓段落提及的區域從完整平面底圖浮起。附全國縣市、鄉鎮市區及村里三層 TopoJSON。 | `$taiwan-area-map` | `/taiwan-area-map` |
| [100 點比例敘事](skills/dot-storytelling/SKILL.md) | 用同一組 100 個 SVG 節點呈現各段比例，每點代表一個百分點。附點陣分組、章節切換與圖例更新的範例程式。 | `$dot-storytelling` | `/dot-storytelling` |

例如在 Claude Code 輸入 `/large-image-scroll 沿這張大圖依序巡覽三個地點`，在 Codex 則可輸入 `用 $large-image-scroll 沿這張大圖依序巡覽三個地點`。

地圖資料包含 22 筆縣市、368 筆鄉鎮市區與 7,856 筆村里層級面域。村里圖資以 gzip 提供，解壓後即可取得 TopoJSON。來源日期、授權與處理方式見 [圖資說明](skills/taiwan-area-map/data/SOURCES.txt)。

## 延伸教學與範例

教學網站提供逐步解說與可操作的範例。 [Web Skills 2048 互動教學](https://p4css.github.io/webskill2048/)

也可從安裝技能的專案根目錄啟動本機預覽。下列指令使用 Codex 的專案安裝路徑，Claude Code 請換成 `.claude/webskill2048`。需要 Python 3，村里範例另需支援 `DecompressionStream` 的瀏覽器。

```sh
python3 -m http.server 8000 --bind 127.0.0.1 --directory .agents/skills/webskill2048
```

啟動後可開啟 [本機教學首頁](http://127.0.0.1:8000/)。「獨立 Demo」連結通往各技能的 `demo.html`。
