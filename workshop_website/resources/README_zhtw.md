# 工作坊資源

> **語言 / Language：** [English](README.md)

此資料夾包含三天 **Azure 應用程式現代化** 工作坊的支援教材與設定檔。

## 工作坊文件

- [`Agenda.md`](Agenda.md) - 完整的三天工作坊議程，包含課程概述、先決條件、學習目標、每日主題、實作實驗及預期成果。
- [`Administrator Handout.docx`](Administrator%20Handout.docx) - 提供講師與工作坊管理員使用的管理指引及環境設定資訊。

## 簡報 PDF

- [`pdfs/day1.pdf`](pdfs/day1.pdf) - 第 1 天：Azure 基礎概念與應用程式現代化。
- [`pdfs/day2.pdf`](pdfs/day2.pdf) - 第 2 天：應用程式與資料庫移轉。
- [`pdfs/day3.pdf`](pdfs/day3.pdf) - 第 3 天：應用程式安全現代化與 DevSecOps。

## Azure 設定檔

- [`Azure Policy Parameters.json`](Azure%20Policy%20Parameters.json) - Azure Policy 參數，用於限制部署僅能使用核准的資源類型及 `Taiwan North`（台灣北部）位置。
- [`Complete Admin Configuration.json`](Complete%20Admin%20Configuration.json) - 管理員整合設定：
  - Azure Policy 資源類型與位置限制。
  - 第 3 天 MSAL 使用者登入實驗所需的 Microsoft Entra 租用戶設定。
  - 單一租用戶 Web 應用程式註冊指引、重新導向 URI 格式、權限及清理建議。
