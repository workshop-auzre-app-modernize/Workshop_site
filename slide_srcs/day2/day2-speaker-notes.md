# App Modernization for Azure
# Day 2：應用程式與資料庫移轉至 Azure
## Speaker Notes

- 課程時間：4 小時（240 分鐘）
- 投影片數量：21 頁
- 投影片編號：Slides 1–21
- 對象：Developers、IT Professionals、DevOps Engineers、Solution Architects
- 程度：Beginner to Intermediate

---

# Module 1：應用程式移轉策略

- 時間：30 分鐘
- 投影片：Slides 1–3

## Slide 1：應用程式移轉（Application Migration）簡介

### 講解目標

區分 Migration 與 Modernization，理解應用程式的相依資源。

### 講師講稿

Day 1 已將 ASP.NET Core Application 部署至 Azure App Service，但這只是現代化的第一步。企業應用程式通常依賴 Database、File Storage、Authentication Services、External APIs 與 Background Jobs。Migration 重點是轉移執行環境並維持服務；Modernization 則進一步改善架構、安全、部署與維運。

### 實務案例或教學引導

若 Web App 已在 Azure，但 SQL Server 仍在 On-premises，還需要處理網路連線與資料庫移轉。

### 教學提醒

提醒學員：Cloud Migration 不等於完成 Application Modernization。

## Slide 2：應用程式評估（Assessment）與相依性分析（Dependency Analysis）

### 講解目標

辨識 Runtime、Configuration、Database 與 Network Dependencies。

### 講師講稿

在移轉前，先盤點 .NET Runtime、第三方套件、作業系統依賴、Configuration、Authentication、效能與資料流向。相依性分析不只檢查程式碼，也要檢查排程工作、共用檔案、外部 API 與 SQL Server。Assessment 的產出應包含相容性風險、待修正項目及移轉順序。

### 實務案例或教學引導

若原本的 Connection String 指向 SQLSERVER01，移轉後必須重新設定資料庫端點及驗證方式。

### 教學提醒

不要把 Assessment 當作單純的工具報告；必須把結果轉換成可執行的 Migration Plan。

## Slide 3：規劃 Azure 應用程式移轉

### 講解目標

掌握 Discover、Assess、Plan、Prepare、Migrate、Validate、Cutover 與 Optimize。

### 講師講稿

完整移轉流程從盤點與評估開始，接著確認 Target Architecture、成本、停機時間、資料一致性與 Rollback Plan。完成 Azure Environment 準備後才進行移轉。移轉完成需驗證功能、效能、安全與資料，最後再進行正式 Cutover 與持續最佳化。

### 實務案例或教學引導

本課程的 Day 1、Day 2、Day 3 分別對應應用程式部署、資料庫移轉，以及安全與自動化改善。

### 教學提醒

正式環境一定要規劃 Rollback Criteria，不能只依賴部署成功訊息。

---

# Module 2：應用程式移轉至 Azure

- 時間：30 分鐘
- 投影片：Slides 4–5

## Slide 4：將應用程式移轉至 Azure App Service

### 講解目標

了解 App Service 的 Runtime、設定、檔案與網路相容性。

### 講師講稿

Azure App Service 是 Managed Web Hosting Platform，但應用程式仍需檢查 .NET Version、Windows-specific Components、第三方套件與環境設定。Configuration 可使用 App Service Application Settings。若程式依賴本機檔案，應評估 Azure Blob Storage 或其他 Persistent Storage。若要存取內部 API 或資料庫，則需另外規劃 Network Connectivity。

### 實務案例或教學引導

ASP.NET Core 網站若依賴本機上傳目錄，在 Scale Out 時可能面臨資料存取一致性問題。

### 教學提醒

Managed Platform 減少基礎架構管理，不會自動解決應用程式相容性與安全性。

## Slide 5：容器化應用程式移轉：Azure Container Apps 與 AKS

### 講解目標

比較 Container Apps 與 AKS 的使用情境。

### 講師講稿

Containerization 將 Application 與 Runtime Dependencies 封裝成 Container Image。Azure Container Apps 適合一般容器化 API、Microservices、Background Workers 與 Event-driven Workloads；AKS 適合需要 Kubernetes API、進階 Orchestration 與更高平台控制能力的團隊。選擇時需考量營運複雜度、團隊能力與應用程式需求。

### 實務案例或教學引導

ASP.NET Core Web App 可使用 App Service；Containerized Worker 可評估 Container Apps；需要 Kubernetes 原生控制的系統再評估 AKS。

### 教學提醒

Containerization 不等於必須使用 Kubernetes。

---

# Module 3：資料庫現代化

- 時間：35 分鐘
- 投影片：Slides 6–8

## Slide 6：資料庫現代化（Database Modernization）簡介

### 講解目標

理解資料庫移轉與資料庫現代化的差異。

### 講師講稿

Database Migration 主要移轉 Schema 與 Data；Database Modernization 還包含備份、可用性、擴展、驗證、監控與維運模式的改善。當 Web App 已移至 Azure 而 Database 留在 On-premises，可能仍有延遲、連線與維運依賴。選擇 Target Platform 前必須先做相容性評估。

### 實務案例或教學引導

SQL Server on Azure VM 可保留較多傳統管理方式；Azure SQL Database 則減少許多平台維運工作。

### 教學提醒

不要預設所有 SQL Server 都適合直接移轉至 Azure SQL Database。

## Slide 7：Azure SQL 部署選項：SQL Database、Managed Instance 與 SQL Server on Azure VMs

### 講解目標

比較三種 Azure SQL Deployment Models。

### 講師講稿

Azure SQL Database 是 PaaS Database Service，適合相容的 Cloud Applications。Azure SQL Managed Instance 提供較高的 SQL Server Instance-level Compatibility。SQL Server on Azure VM 是 IaaS，提供較多 OS 與 SQL Server 管理控制權，但也承擔較多維運責任。三者的選擇取決於功能相容性、網路、效能、成本與管理需求。

### 實務案例或教學引導

一般 ASP.NET Core 商務資料庫可優先評估 Azure SQL Database；大量 Instance-level Dependencies 可能更適合 Managed Instance。

### 教學提醒

相容性不能只看產品名稱，應檢查實際使用的 SQL Features。

## Slide 8：如何選擇適合的 Azure SQL 部署模型

### 講解目標

使用 Compatibility、Operations、Performance、Availability 與 Cost 評估。

### 講師講稿

先列出 SQL Server Agent Jobs、Cross-database References、Linked Servers、特殊 T-SQL 與其他 Instance-level Dependencies，再確認備份、復原、效能、資料量、授權與管理能力。Azure SQL Database 是本課程的 Target，因為 Sample Database 的設計假設不依賴不支援的 Instance-level Features。

### 實務案例或教學引導

若 Assessment 發現 SQL Server Agent Job，應評估將排程移至其他 Azure 服務，而非假設目標平台直接支援。

### 教學提醒

Database Assessment 通過後仍須進行 Application Testing。

---

# Module 4：Azure Database Migration Service

- 時間：50 分鐘
- 投影片：Slides 9–12

## Slide 9：Azure Database Migration Service（DMS）簡介

### 講解目標

認識 DMS 的角色、權限與連線需求。

### 講師講稿

Azure Database Migration Service 協助協調支援的資料庫移轉工作。此情境涉及 Source SQL Server、Target Azure SQL Database、Migration Service、Database Permissions 與 Network Connectivity。部分工作流程會用到 Self-hosted Integration Runtime，應依照已驗證的官方流程準備。DMS 不會取代相容性評估與移轉後驗證。

### 實務案例或教學引導

講師可展示 Source、DMS、Target 之間的資料流與控制流程。

### 教學提醒

是否需要 SHIR 取決於 Migration Workflow 與備份存取方式，不可一概而論。

## Slide 10：SQL Server 資料庫移轉評估（Migration Assessment）

### 講解目標

辨識 Unsupported Features、Warnings 與 Migration Blockers。

### 講師講稿

Azure SQL Database 與 SQL Server 並非完全相同。Assessment 應檢查 Tables、Views、Stored Procedures、Functions、Triggers，以及 SQL Server Agent Jobs、Cross-database Dependencies、Linked Servers 等功能。將結果區分為 Supported、Warning 與 Blocking Issue，並制定 Remediation Plan。

### 實務案例或教學引導

來源系統若有 SQL Server Agent Job，應安排替代排程機制並測試。

### 教學提醒

Assessment 不只是測試連線；重點是辨識平台相容性問題。

## Slide 11：Online Migration 與 Offline Migration 比較

### 講解目標

理解停機時間與資料同步差異。

### 講師講稿

Offline Migration 通常需要 Planned Downtime，避免來源資料在移轉期間產生未同步的寫入。Online Migration 在支援的情境下利用持續同步降低 Cutover Downtime，但增加同步與切換複雜度。本課程採用 SQL Server 到 Azure SQL Database 的 DMS Offline Migration。

### 實務案例或教學引導

示範停寫、移轉、驗證、更新 Connection Configuration、恢復服務的順序。

### 教學提醒

Online Migration 不代表零停機；實際能力需依目標平台與工具確認。

## Slide 12：SQL Server 移轉至 Azure SQL Database 的工作流程

### 講解目標

掌握 Assessment、Preparation、Execution、Validation 與 Cutover。

### 講師講稿

首先確認來源版本、Schema、資料量與相依性；其次建立 Azure SQL Database 並設定 Connectivity、Authentication 與 Permissions。接著準備 DMS 與必要的 Integration Runtime，執行 Offline Migration。完成後比對 Schema、Data 與重要查詢，最後更新 Application Configuration 並執行 End-to-end Validation。

### 實務案例或教學引導

可以用流程圖標示 Source SQL Server、DMS、Azure SQL Database、App Service 的關係。

### 教學提醒

Migration Completed 不等於 Application Cutover Completed。

---

# Module 5：Hands-on Lab 2

- 時間：50 分鐘
- 投影片：Slides 13–18

## Slide 13：Lab 2：資料庫移轉情境與先決條件

### 講解目標

說明 Lab 的環境、目標與成功條件。

### 講師講稿

Day 1 已將 ASP.NET Core Application 部署到 App Service。現在要把 SQL Server Sample Database 移轉到 Azure SQL Database。Lab 包含來源檢查、Assessment、Target Preparation、Offline Migration 與 Validation。學員需有 Azure Subscription、適當權限、Source Database 與可用的 Network Path。

### 實務案例或教學引導

講師預先準備 Source SQL Server、Sample Data、Migration Permissions 與備用 Target Database。

### 教學提醒

50 分鐘 Lab 應使用預先驗證的環境，避免把時間耗在建立網路與權限。

## Slide 14：評估 SQL Server 資料庫相容性

### 講解目標

引導學員閱讀 Assessment Findings。

### 講師講稿

先檢查 SQL Server Version、Database Name、Schema、Data Size 與 Stored Procedures。使用預先準備的 Assessment Tool 或 Report，辨識 Unsupported Features、Warnings 與 Blockers。對於 Blocker，說明修正策略；在本次短時間 Lab 中，可使用已修正的 Sample Database 繼續。

### 實務案例或教學引導

請學員指出一項 Warning 與一項 Blocking Issue，並說明處理方式。

### 教學提醒

不要在課堂上臨時修正大量複雜 SQL 相容性問題。

## Slide 15：準備目標 Azure SQL Database

### 講解目標

建立 Target Database 並驗證連線。

### 講師講稿

在 Azure Portal 選擇 Subscription、Resource Group、Database Name、Logical SQL Server、Compute 與 Storage。依 Lab 需求設定 Firewall、Network Connectivity、Authentication 與 Migration Account Permissions。使用 SQL Client 驗證 Target Database 可以連線，並確認必要的 Database Roles。

### 實務案例或教學引導

講師可展示 Logical SQL Server 與單一 SQL Database 的關係。

### 教學提醒

避免開放過度寬鬆的 Firewall Rules；僅授予 Migration 必要權限。

## Slide 16：執行資料庫移轉

### 講解目標

示範 DMS Offline Migration 與進度監控。

### 講師講稿

確認 DMS Instance、Source Connection、Target Connection 及必要的 Integration Runtime 均已準備完成。選取 Source Database，確認 Migration Mode、Schema 與 Data 選項，啟動 Migration 並檢視 Status、Progress 與 Errors。若等待時間過長，切換至預先完成的 Target Database 進行後續驗證。

### 實務案例或教學引導

請學員觀察 Migration Status 並記錄成功與失敗的判斷依據。

### 教學提醒

Portal 操作可能更新；授課前必須實際走完官方支援的工作流程。

## Slide 17：驗證移轉後的資料庫

### 講解目標

區分 Schema、Data 與 Application Validation。

### 講師講稿

DMS 顯示 Completed 後，先檢查 Tables、Views、Stored Procedures、Indexes 與 Constraints，再比較來源和目標的重要資料。Row Count 可作為初步驗證，但還需要檢查重要 Records、Relationships、Data Integrity 與 Critical Queries。最後確認應用程式使用的資料庫物件可正常執行。

### 實務案例或教學引導

SQL 範例：`SELECT COUNT(1) AS TotalRecords FROM dbo.Customers;` 請依實際 Sample Database 的資料表名稱調整。

### 教學提醒

Row Count 相同不代表內容完全一致。

## Slide 18：常見資料庫移轉問題與 Troubleshooting

### 講解目標

建立以 Logs 與 Failed Stage 為核心的排錯流程。

### 講師講稿

常見問題包括 Network Connectivity、Firewall、DNS、Authentication、Permissions、Unsupported Schema Objects、Data Type Compatibility 與 Constraint Violations。排錯時先找出失敗階段，再檢查 DMS Status、Error Messages、Source 與 Target Connectivity、Permissions 和 Assessment Findings。修正後才重試支援的操作。

### 實務案例或教學引導

示範區分 Connection Failure 與 Schema Compatibility Failure，避免使用同一種處理方式。

### 教學提醒

不要在原因未確認前反覆重新執行 Migration。

---

# Module 6：應用程式與資料庫整合

- 時間：30 分鐘
- 投影片：Slides 19–20

## Slide 19：將 ASP.NET Core 應用程式連接至 Azure SQL Database

### 講解目標

了解 Connection Configuration 與 Application Validation。

### 講師講稿

完成 Database Migration 後，需更新 ASP.NET Core Application 的 Connection String 或相關設定，讓 App Service 連接新的 Azure SQL Database。建議使用 App Service Application Settings，而非將 Credentials 寫入 Source Code。連線設定應包含 Server、Database、Encryption 與支援的 Authentication Method。完成後測試資料查詢與主要業務功能。

### 實務案例或教學引導

Connection String 可指定 Server、Database、Encrypt 與 TrustServerCertificate 等設定，但仍需另外配置適當的 Authentication Method。

### 教學提醒

Day 3 再導入 Managed Identity 與 Passwordless Authentication。

## Slide 20：Azure SQL 連線設定、Networking 與 Configuration

### 講解目標

區分 Network Connectivity、Authentication 與 Authorization。

### 講師講稿

應用程式成功存取 Azure SQL Database，必須同時具備正確 Network Path、有效身分驗證與資料庫授權。Public Endpoint 需設定適當的 Firewall Rules；Private Connectivity 可評估 Azure SQL Private Endpoint、App Service VNet Integration 與 Private DNS。VNet Integration 主要處理 App Service 的 Outbound Connectivity，而 Private Endpoint 提供支援服務的 Private Inbound Endpoint。

### 實務案例或教學引導

如果 DNS 仍解析到 Public Endpoint，Application 可能無法透過預期的 Private Network Path 連線。

### 教學提醒

建議檢查 Server Name、Database Name、DNS、Firewall、Authentication 與 Application Logs。

---

# Module 7：課程回顧與 Q&A

- 時間：15 分鐘
- 投影片：Slide 21

## Slide 21：Day 2 課程總結與重點回顧

### 講解目標

整合 Migration、Database Modernization、DMS 與 Application Integration。

### 講師講稿

今天從 Application Assessment 與 Dependency Analysis 開始，接著比較 Azure SQL Database、Managed Instance 與 SQL Server on Azure VMs。實作部分使用 DMS Offline Migration，強調 Assessment、Execution、Schema Validation、Data Validation 與 Application Connectivity。Day 3 將延伸到 Microsoft Entra ID、MSAL、Managed Identity、Key Vault、GitHub Actions、Bicep 與 Application Insights。

### 實務案例或教學引導

可向學員提出以下問題：Migration 與 Modernization 有何差異？為何需要 Assessment？DMS 顯示 Completed 後，為何仍需要 Validation？Private Endpoint 與 VNet Integration 有何差異？

### 教學提醒

課程結語：Day 1 完成 Application Hosting；Day 2 完成 Database Migration；Day 3 將改善 Security、Automation 與 Monitoring。

---

# Day 2 Speaker Notes 使用建議

## 教學時間配置

| Module | Slides | Duration |
|---|---|---:|
| 應用程式移轉策略 | 1–3 | 30 分鐘 |
| 應用程式移轉至 Azure | 4–5 | 30 分鐘 |
| 資料庫現代化 | 6–8 | 35 分鐘 |
| Azure Database Migration Service | 9–12 | 50 分鐘 |
| Hands-on Lab 2 | 13–18 | 50 分鐘 |
| 應用程式與資料庫整合 | 19–20 | 30 分鐘 |
| 課程回顧與 Q&A | 21–21 | 15 分鐘 |
| Total | 21 Slides | 240 分鐘 |

## 講師準備事項

### Source SQL Server

- 準備可連線的 SQL Server Sample Database。
- 確認 Sample Data 與 Migration Account Permissions。

### Azure SQL Database

- 準備 Target Database、Network Connectivity 與 Database Permissions。
- 預先測試 SQL Client Connection。

### Azure Database Migration Service

- 確認 DMS Offline Migration Workflow。
- 依實際情境確認是否需要 Self-hosted Integration Runtime。
- 預先完成 Migration Test 與備用資料庫。

### Application Integration

- 確認 Day 1 的 ASP.NET Core Application 正常運作。
- 準備 Azure SQL Connection Configuration 與基本功能測試。

## 參考文件

- [Azure Database Migration Service Offline Migration Tutorial](https://learn.microsoft.com/data-migration/sql-server/database/database-migration-service)
- [SQL Server to Azure SQL Database Assessment Rules](https://learn.microsoft.com/data-migration/sql-server/database/assessment-rules)
- [Self-hosted Integration Runtime for Database Migrations](https://learn.microsoft.com/data-migration/sql-server/self-hosted-integration-runtime)
