# App Modernization for Azure
# Day 2：應用程式與資料庫移轉至 Azure
## Speaker Notes

- 課程時間：4 小時（240 分鐘）
- 投影片數量：31 個內容頁（不含標題頁）
- 投影片編號：Slides 1–31 對應 `index.qmd` 中的二級標題；不含標題頁
- 目標對象：Developers、IT Professionals、DevOps Engineers、Solution Architects
- 課程程度：Beginner to Intermediate

---

# Module 1：應用程式移轉基礎與規劃

- 時間：45 分鐘
- 投影片：Slides 1–9

## Slide 1：應用程式移轉（Application Migration）簡介

### 講解目標

區分 Application Migration 與 Application Modernization，並說明企業移轉應用程式的原因。

### 講師講稿

Application Migration 是將既有應用程式及其相依資源移至新的 Hosting Environment，並確保服務持續正常運作；Migration 重點是轉移執行環境，Modernization 則進一步改善架構、部署、安全與維運方式。

可從 Infrastructure Modernization、Scalability、Reliability、Security 與 Operational Efficiency 五個面向說明企業為何需要移轉。也要提醒學員：部署到雲端不等於完成現代化，應用程式仍可能保留原本的架構限制與維運模式。

### 實務案例或教學引導

以 Day 1 已部署至 Azure App Service 的 ASP.NET Core 應用程式為例：應用程式 Hosting 已移至 Azure，但如果 SQL Server、檔案儲存、Authentication 或 External API 仍留在不同環境，就仍需要處理完整相依性。

### 教學提醒

一開始先讓學員分辨「改變執行環境」與「改變應用程式架構」的差異。

---

## Slide 2：應用程式現代化觸發因素圖

### 講解目標

透過圖示說明常見的現代化驅動因素。

### 講師講稿

請學員觀察圖中的 Trigger 類別，例如成本、維運負擔、擴展需求、可靠性、安全性與商務變更。企業通常不是只因為「要上雲」而啟動移轉，而是由多項技術或商務因素共同驅動。

可以請學員連結自己的系統現況，辨識最明顯的觸發因素，以及哪些因素真正具有優先順序。

### 教學提醒

不要只聚焦技術驅動；移轉決策應同時考量商務價值、風險與時程。

---

## Slide 3：Application Migration 的主要挑戰

### 講解目標

辨識 Migration 前後常見的相容性、相依性與停機風險。

### 講師講稿

主要挑戰包括 Application Compatibility、Infrastructure Dependencies、Database Dependencies、Network Connectivity、Security Requirements 與 Downtime Management。移轉時應先確認應用程式在新環境中的 Runtime、設定、權限、網路與資料存取是否仍然可用。

Migration 與 Modernization 是不同層次：Migration 是移至新執行環境；Modernization 則進一步改善應用程式架構、部署、自動化、安全性與維運方式。

### 教學提醒

提醒學員不要把成功標準只訂為「應用程式成功部署」，應至少包含功能、資料、效能、安全與停機評估。

---

## Slide 4：應用現代化（App Modernization）執行時間序

### 講解目標

建立 Application Modernization 的階段性流程與時間序。

### 講師講稿

Modernization 通常依序包含評估、架構與策略設計、實施、測試驗證、部署及持續優化。這不是一次性活動；Cutover 後仍要監控效能、成本、安全與可用性。

時間序中的重點是先評估現況，再決定移轉與現代化程度，避免在沒有盤點相依性的情況下直接改碼或部署。

### 教學提醒

強調 Assessment、Plan、Migration 與 Optimize 都是必要環節，否則容易出現測試不足或無法回復的移轉。

---

## Slide 5：探索發現：應用程式評估與相依性分析

### 講解目標

了解 Assessment 與 Dependency Analysis 的範圍及產出。

### 講師講稿

開始 Migration 前，應先確認 Application Runtime、Framework Version、Operating System Requirements、Third-party Libraries、Configuration Settings、Authentication Mechanisms 與 Performance Requirements。

Dependency Analysis 要確認外部資源，包括 SQL Server、檔案儲存、External APIs、Authentication Services、Network Services 與 Background Jobs。投影片列出的工具包含 Azure Catalyst（投影片註記原稱 Azure Migrate）、Azure App Service Migration Assistant、Azure SQL Migration Assessment Tools 與 Application Performance Monitoring Tools。實際授課時應以官方文件與入口網站顯示的名稱及功能為準。

Assessment 階段的產出應包含 Application Inventory、Dependency Map、Application Dependency Map（ADM）Diagram、Compatibility Issues、Migration Risks 與 Recommended Migration Strategy。

### 實務案例或教學引導

若 Connection String 指向內部 SQL Server 名稱，移轉後就要重新評估端點、DNS、防火牆、驗證方式與權限。

### 教學提醒

不要把 Assessment 當作單純工具報告；結果必須轉成可執行的 Migration Plan。

---

## Slide 6：範例 ADM Diagram

### 講解目標

理解如何用 Application Dependency Map 表達應用程式與相依資源的關係。

### 講師講稿

請學員辨識圖中的 Application、Database、File Storage、External Service、Network Boundary 與資料流向。ADM 不只是畫出元件，也要記錄通訊協定、連線位置與潛在單點風險。

圖中的相依性可用來決定移轉順序、網路需求、資料切換順序以及需要保留的相容性。

### 教學提醒

可請學員指出哪些相依性應先移轉、哪些可分階段處理、哪些會造成 Cutover 阻擋。

---

## Slide 7：Migration Strategy：規劃應用程式移轉至 Azure

### 講解目標

掌握 Discover 到 Optimize 的完整 Migration Planning Process。

### 講師講稿

流程包含 Discover、Assess、Plan、Prepare、Migrate、Validate、Cutover 與 Optimize。規劃時要考量 Business Criticality、Migration Downtime、Data Consistency、Rollback Strategy、Security and Compliance 與 Cost Estimation。

成功標準包括應用程式功能正常、資料正確完整、效能符合需求、安全控制正常，以及停機時間符合接受範圍。正式環境應明確定義完成與回復條件。

### 實務案例或教學引導

本課程可串起 Day 1 的 Application Hosting、Day 2 的 Database Migration，以及 Day 3 的 Security、Automation 與 Monitoring。

### 教學提醒

Cutover 前必須有驗證與 Rollback Criteria，不可只以部署成功作為完成標準。

---

## Slide 8：將應用程式移轉至 Azure App Service

### 講解目標

了解移至 Azure App Service 時的 Runtime、設定、檔案與網路考量。

### 講師講稿

Azure App Service 是 Managed Hosting Platform，適合許多 Web Application 與 REST API。移轉前要確認 Runtime Compatibility、Framework Version、Application Settings、Environment Variables、Connection Strings、Logging Configuration 與檔案系統相依性。

本機檔案儲存會在 Scale Out 時造成一致性問題；應評估 Blob Storage 或其他 Persistent Storage。若應用程式要存取資料庫、內部 API 或其他私人網路資源，也要額外規劃 Network Connectivity。

Migration Workflow 為 Assess、Create App Service、Configure Runtime and Settings、Deploy、Validate。

### 教學提醒

Managed Platform 會減少基礎架構管理，但不會自動解決應用程式相容性、網路或安全問題。

---

## Slide 9：容器化應用程式移轉：Azure Container Apps 與 AKS

### 講解目標

比較 Azure Container Apps 與 Azure Kubernetes Service 的適用情境。

### 講師講稿

Containerization 可將 Application 與 Runtime Dependencies 封裝成 Container Image，帶來一致的 Runtime Environment、可攜式部署套件、相依性隔離、CI/CD 整合及微服務支援。

Azure Container Apps 適合 Containerized API、Microservices、Background Workers 與 Event-driven Application，具備 Managed Container Platform、Event-driven Scaling 與 Container Revision Management。

AKS 適合需要 Kubernetes API、複雜 Microservices、進階 Container Orchestration 或完整 Kubernetes 控制能力的工作負載。選擇時要比較管理複雜度、團隊能力及部署需求。

### 教學提醒

Containerization 不代表一定需要 Kubernetes；若不需要 Kubernetes 原生控制，Container Apps 通常是較簡單的選項。

---

# Module 2：GitHub Copilot 現代化實作

- 時間：35 分鐘
- 投影片：Slides 10–13

## Slide 10：Lab 2.1：應用程式移轉至 Azure App Service

### 講解目標

說明 Lab 2.1 的環境需求與來源專案。

### 講師講稿

Lab 使用 Modernize with Confidence Bootcamp 中 Lab 02 Upgrade with GitHub Copilot Modernization 與 Lab 03 Modernize the App Code for Azure 的簡化流程。

先確認 Azure Subscription、Azure App Service 與 App Service Plan，以及 Windows 開發環境、.NET Framework 4.8 Developer Pack、.NET SDK 10、Git、Visual Studio Code、GitHub Copilot 訂閱、GitHub Copilot Modernization 與 C# Dev Kit。若適用也要準備 SQL Server，並複製 [caldova-retail-legacy](https://github.com/workshop-auzre-app-modernize/caldova-retail-legacy) 原始程式碼。

### 教學提醒

授課前確認所有工具與 Azure 資源已可使用，避免 Lab 時間耗在環境準備。

---

## Slide 11：Visual Studio Code with GitHub Copilot Modernization Extension

### 講解目標

介紹 GitHub Copilot Modernization 擴充套件及支援的語言。

### 講師講稿

GitHub Copilot Modernization 已整合 .NET、Java、Python 與 Node.js 支援，可由 VS Code 擴充套件介面搜尋「copilot modernization」安裝。

此工具可協助 Assessment、相容性分析、升級建議、任務規劃及實作流程，但仍需要開發者審核產出，不能把 AI 建議視為已驗證的完成結果。

### 教學提醒

提醒學員先確認工作區、分支與目標專案，再啟動任何自動化升級流程。

---

## Slide 12：Lab 操作流程

### 講解目標

完成 Lab 2.1 的環境初始化、評估與現代化操作。

### 講師講稿

先在專案工作區執行投影片的 `/init` 提示，要求 Copilot 分析不熟悉的 Legacy .NET Framework 專案並仔細描述各元件，建立供後續使用的 Copilot Instructions。Copilot 可能嘗試建置專案；應檢查產生的指引與實際專案版本是否一致，不要假設分析或建置一定成功。

接著啟動 GitHub Copilot Modernization 擴充套件、選擇 Start Assessment，再選擇 Custom Assessment。本 Lab 目前只選 Cloud Readiness 與 Azure App Service（Linux），並且必須選取 Full analysis，讓 AI Agent 執行完整分析。

等待報告產生後，檢視現代化需求與建議。投影片將此工作連結至 Application Portfolio Analysis；本次練習聚焦單一範例專案，與盤點整個應用程式組合的規模不同。

### 實務案例或教學引導

可請學員比較 Assessment 報告中的相容性問題、Azure 目標平台及實際需要修改的程式碼。

### 教學提醒

Instruction/Agent 的分析是起點；報告中的建議仍須透過建置、測試及人工審查驗證。

---

## Slide 13：Lab 2.1 Step 2: Update the Application

### 講解目標

示範使用現代化工具協助升級 .NET 與更新應用程式架構。

### 講師講稿

可使用擴充套件的 Upgrade to a newer version of .NET 功能，或透過 GitHub Copilot Upgrade Agent 分階段更新程式碼。先確認升級結果可建置，再依投影片示範提示評估是否將 MVC Pages 逐頁轉換為 Blazor。Blazor 轉換是示範選項，不是部署至 App Service 的必要條件。

第一組提示要求先建立 `blazor-ui-refresh` 分支，盤點 MVC 元件並選擇適合的 Blazor 互動模式，逐頁轉換並保留路由、版面、驗證、媒體與使用者行為。第二組提示要求建置與執行應用程式，驗證頁面、圖片、登入與購物車，並檢查舊 MVC 路由；投影片使用 alice、bob 與範例密碼進行測試，僅適用於該練習資料，不應用於正式環境。確認變更與測試後，再依需求提交並推送分支。

第三組提示要求建立 `azure-code-prep` 分支，先提出僅涉及 App Code 的計畫並停止等待審查：不處理 Dockerfile、IaC 或 `infra/`，保留現有資料庫與連線，集中 Startup 設定，並在 `appsettings.json` 列出空白設定項。Redis、Application Insights 與其他新服務必須是可選且由設定驅動：空白時維持原有行為，部分設定時啟動失敗並顯示清楚錯誤。

要求 Agent 說明每項 Task 的 Azure 風險、選用方式與進度；計畫核准後再分項實作、建置與測試。最後仍須依 Lab 目標設定並部署至 App Service，驗證應用程式；投影片的範例提示本身不等於完成部署。

### 教學提醒

保留現有行為與測試，是現代化升級的成功門檻；不要因為畫面現代化而忽略驗證、路由及資料流程。

---

# Module 3：資料庫現代化與 Azure SQL

- 時間：35 分鐘
- 投影片：Slides 14–17

## Slide 14：資料庫現代化（Database Modernization）簡介

### 講解目標

區分 Database Migration 與 Database Modernization。

### 講師講稿

Database Migration 是將 Schema 與 Data 移至新的 Database Platform；Database Modernization 則進一步改善 Architecture、Authentication、Scalability、Availability、Monitoring 與 Operational Management。

常見驅動因素包括 Legacy Infrastructure、Maintenance Overhead、Limited Scalability、Backup and Recovery、Security and Compliance 與 High Availability。

對照常見選項：SQL Server on Azure VMs、Azure SQL Managed Instance 與 Azure SQL Database。

### 教學提醒

移轉前應先做 Database Assessment，且不要假設所有 SQL Server 都適合直接移至 Azure SQL Database。

---

## Slide 15：Azure SQL 部署選項

### 講解目標

比較 Azure SQL Database、Managed Instance 與 SQL Server on Azure VM。

### 講師講稿

Azure SQL Database 是 PaaS Database Service，適合相容的 Cloud Application，具有內建備份與高可用性能力。Azure SQL Managed Instance 是 Managed SQL Server Instance，提供較高的 Instance-level Compatibility。SQL Server on Azure VM 是 IaaS，提供完整 OS 與 SQL Server 控制，但 Customer 負責更多維運。

比較時從 Service Model、OS Management、SQL Server Compatibility、Infrastructure Control 與典型使用情境五個面向說明。

### 教學提醒

相容性不能只看資料庫名稱或版本；應確認實際使用的 SQL Features、Jobs、Linked Servers 與 Cross-database 需求。

---

## Slide 16：Azure SQL Deployment Models Comparison

### 講解目標

透過比較圖選擇符合相容性與管理需求的部署模型。

### 講師講稿

請學員觀察三種目標平台的管理責任與控制程度。平台越接近 IaaS，Customer 保留的控制越高，但維運責任也越多。

本課程的 Lab 使用 Azure SQL Database，因為其目標是減少平台維運並採用 Managed PaaS，但前提是評估結果確認沒有阻擋相容性的 Instance-level Feature。

### 教學提醒

選擇目標平台時也要納入成本、授權、資料量、備份、災難復原與團隊能力。

---

## Slide 17：如何選擇適合的 Azure SQL 部署模型

### 講解目標

使用 Compatibility、Management、Performance、Availability 與 Cost 建立決策準則。

### 講師講稿

先確認 SQL Server Features、T-SQL、Instance-level Dependencies、OS 或 SQL 維護需求、CPU/Memory/Storage、Transaction Throughput、備份保留與災難復原，再估算 Compute、Storage、Licensing 與 Operational Overhead。

Decision Examples：

- 一般 Web Application Database 優先評估 Azure SQL Database。
- 大量 SQL Server Instance-level Features 評估 Managed Instance。
- 需要完整 OS 與 SQL Server Control 評估 SQL Server on Azure VM。

沒有特殊 Instance-level 相依性時，Azure SQL Database 是優先候選。

### 教學提醒

Assessment 通過後仍須進行 Application Testing，不能只依賴相容性報告。

---

# Module 4：Azure Database Migration Service

- 時間：45 分鐘
- 投影片：Slides 18–22

## Slide 18：Azure Database Migration Service（DMS）簡介

### 講解目標

認識 DMS 的角色、元件與移轉考量。

### 講師講稿

Azure Database Migration Service 協助協調支援來源資料庫至 Azure Database Platform 的移轉，包括 Source/Target Connectivity、Migration Execution、Progress Monitoring 與 Status Tracking。

元件包括 Source Database、Target Database、DMS、Network Connectivity、Migration Credentials，以及依情境需要的 Self-hosted Integration Runtime。

本課程的 Source 是 SQL Server，Target 是 Azure SQL Database，Migration Mode 是 Offline Migration。DMS 不取代 Assessment 與移轉後驗證。

### 教學提醒

是否需要 Self-hosted Integration Runtime 要依實際 Source Network、備份存取與官方支援流程確認。

---

## Slide 19：SQL Server 資料庫移轉評估（Migration Assessment）

### 講解目標

辨識 Unsupported、Warning 與 Blocking Findings。

### 講師講稿

Assessment 範圍包括 Tables、Views、Stored Procedures、Functions、Triggers，以及 SQL Server-specific Features、Cross-database Dependencies、Instance-level Objects、SQL Server Agent Jobs 與 External Dependencies。

找出 Supported Feature、Compatibility Warning、Unsupported Feature 與 Instance-level Dependency，並將結果轉成 Supported、需修正、需重新設計或需要改變目標平台的處置。

Assessment 應在正式 Migration Execution 前完成，並確認所有 Migration Blockers 已處理或有明確例外。

### 教學提醒

若存在 SQL Server Agent Job，應評估改用其他 Azure 排程機制，不要假設目標平台直接支援相同功能。

---

## Slide 20：Online Migration 與 Offline Migration 比較

### 講解目標

比較兩種 Migration Mode 的停機與複雜度差異。

### 講師講稿

Offline Migration 通常需要 Planned Downtime；移轉期間停止來源寫入，完成 Schema、Data 移轉與驗證後再更新 Application Configuration。

Online Migration 在支援的情境中透過持續同步減少 Cutover Downtime，但有 Initial Load、Change Synchronization 與切換複雜度。

目前本課程採用 SQL Server 至 Azure SQL Database 的 Offline Migration；是否支援 Online 要依工具與目標平台。

### 教學提醒

Online Migration 不代表 Zero Downtime，實際停機仍取決於最終同步、驗證與 Application Cutover。

---

## Slide 21：SQL Server 移轉至 Azure SQL Database 的工作流程

### 講解目標

掌握 Assessment、Target Preparation、Execution、Validation 與 Cutover。

### 講師講稿

Migration Architecture 包含 Source SQL Server、DMS 與 Azure SQL Database。流程依序為 Assessment、Target Preparation、Migration Service Preparation、Migration Execution、Validation 與 Application Cutover。

Assessment 先確認相容性與 Blockers；Target Preparation 建立 Azure SQL Database 並設定 Connectivity、Authentication 與 Permissions；Migration Service Preparation 配置 DMS 與必要 Integration Runtime；Execution 選擇來源、Schema、Data 與 Offline Mode；最後驗證 Schema、Data 與 Application Connectivity，再進行 Cutover。

### 教學提醒

Migration Completed 不等於 Application Cutover Completed；切換應用程式設定後仍需 End-to-end Validation。

---

## Slide 22：Offline Migration Workflow 圖示

### 講解目標

透過架構圖描述 SQL Server Offline Migration 的資料與控制流程。

### 講師講稿

請學員沿著圖示區分 Source、DMS、Target 與 Network。Migration 時應確認來源停止寫入、資料與 Schema 完成傳輸，以及目標已經通過驗證。

圖中的流程可配合課程操作順序：評估、建立目標、設定連線、執行移轉、驗證、更新應用程式設定。

### 教學提醒

可請學員指出失敗最可能發生在哪一段，以及應先檢查哪類 Log 或設定。

---

# Module 5：Hands-on Lab 2

- 時間：50 分鐘
- 投影片：Slides 23–28

## Slide 23：Lab 2.2：資料庫移轉情境與先決條件

### 講解目標

說明 Lab 2.2 的情境、目標與先決條件。

### 講師講稿

Lab 2.1 已將 ASP.NET Core Application 部署到 Azure App Service；目前 Database 仍位於原有 SQL Server。Lab 2.2 要將 Database 移至 Azure SQL Database。

目標包含 Review Source Database、Assess Compatibility、Prepare Azure SQL Database、Execute Offline Migration、Validate Migrated Database 與準備 Application Integration。

學員需要 Azure Subscription、已部署的 ASP.NET Core Application、DMS、Network Connectivity 與適當權限。建立 DMS 時選擇 SQL Server to Azure SQL Database，並確認訂用帳戶中相關 Resource Provider 的註冊狀態與權限；投影片特別提及 `Microsoft.AzureArcData`，目前 DMS 官方教學亦要求註冊 `Microsoft.DataMigration`。

在 Windows 安裝 SQL Server LocalDB 與 SQL Server Management Studio（SSMS），並確認 SSMS 已安裝 **Hybrid and Migration** 功能組件。投影片將此工具寫成 SQL Server Migration Assistant（SSMA），但後續畫面與操作是 SSMS 的移轉功能，兩者不應混淆。

下載 [eshop.bacpac](https://github.com/Azure-Samples/modernize-bootcamp/blob/main/data/eshop.bacpac)，在 SSMS 連接 `(localdb)\MSSQLLocalDB`；對 Databases 按右鍵，選擇 **Create database from bacpac/dacpac (Preview)**，設定資料庫名稱與檔案路徑，選擇 BACPAC 後完成精靈。若看不到選項，檢查 SSMS 版本與功能組件。

### 教學提醒

建議 Instructor 預先準備 Source、Target、Network 與 Permissions，並確認 DMS 所用 Integration Runtime 實際能連線至來源。LocalDB 是使用者範圍的本機執行個體，SSMS 能連線不代表 DMS 一定能連線；若無法透過實際執行身分連接，改用可供 Integration Runtime 存取的 SQL Server，或使用後述 BACPAC 匯入替代流程。

---

## Slide 24：評估 SQL Server 資料庫相容性

### 講解目標

引導學員執行並閱讀 Migration Assessment Findings。

### 講師講稿

先在 SSMS Object Explorer 檢視來源資料庫的屬性，確認 SQL Server Version、Database Name、Database Size、Tables、Views、Stored Procedures 與 Database Dependencies。

依投影片操作：在 SSMS 連接來源後，對資料庫按右鍵選擇 **Migrate SQL Server**，再選 **Run assessment**；檢視建議移轉的資料庫與詳細 Assessment Results，並確認以 Azure SQL Database 為目標。介面名稱或流程可能隨 SSMS 版本改變。

檢查 Unsupported SQL Server Features、Incompatible Objects、Instance-level Dependencies 與 Schema Migration Blockers。需修正 Blockers、記錄 Warnings，並確認 Migration Readiness。

### 實務案例或教學引導

請學員指出一項 Warning、一項 Blocking Issue，以及建議的處置方式。

### 教學提醒

課堂上不應臨時修正大量複雜相容性問題；短時間 Lab 應使用已準備或已修正的 Sample Database。

---

## Slide 25：準備目標 Azure SQL Database

### 講解目標

建立並驗證 Azure SQL Database Target。

### 講師講稿

在 Azure Portal 搜尋 Azure SQL、選擇 SQL Database，設定 Subscription、Resource Group、Database Name、Logical SQL Server、Compute 與 Storage。確認 Public 或 Private Connectivity、Firewall、Client Network Access、DNS、Authentication、Migration Account 與 Database Permissions。

使用 SQL Client Tool 驗證 Target Database 可以連線，並確認 Migration Account 具有必要權限。

### 教學提醒

不要開放過寬的 Firewall Rule；只允許必要來源並依需求採用 Private Connectivity。

---

## Slide 26：執行資料庫移轉

### 講解目標

示範 DMS Source/Target 設定、離線移轉與進度監控。

### 講師講稿

投影片先列出選擇性匯出來源資料庫為 BACPAC、建立 Storage Account 並上傳 BACPAC 的步驟。這些步驟可供後述 BACPAC 匯入替代方案使用；依官方 DMS SQL Server 至 Azure SQL Database 教學，DMS 離線移轉是連線至來源 SQL Server 與目標資料庫，不是以上傳的 BACPAC 作為來源。

主要 DMS 流程：建立或選取 DMS Instance，確認 Source SQL Server、Target Azure SQL Database、Network Connectivity、認證與必要 Integration Runtime。設定 Source Connection、Target Connection、資料庫對應、Schema 與資料表選項及 Offline Migration Mode。開始前停止來源寫入，然後啟動 Migration，監控 Progress、每個資料表的 Status 與 Errors；如選擇移轉缺少的 Schema，也要檢查個別 Schema 錯誤。

若 DMS 流程無法完成，投影片建議以 SSMS 的 BACPAC 操作或 Azure Portal 的 **Import database** 匯入範例資料庫。這是替代流程，不是 DMS 移轉成功；Portal 的一般匯入流程從 Azure Blob Storage 的 BACPAC 建立新的資料庫，需確認名稱、權限、網路與目標設定，再執行相同的資料及應用程式驗證。

若等待時間過長，可切換到預先完成的 Target Database 驗證結果，但仍需實際向學員說明 Migration Status 判斷方式。

### 教學提醒

授課前應實際走完官方支援流程；Portal UI 或推薦方式若更新，先確認正式操作步驟再授課。不要將 BACPAC 上傳步驟誤認為 DMS 離線移轉的必要步驟，也不要將替代匯入說成已完成 DMS 移轉。

---

## Slide 27：驗證移轉後的資料庫

### 講解目標

區分 Schema、Data 與 Application Validation。

### 講師講稿

DMS 顯示 Completed 後，先驗證 Tables、Views、Stored Procedures、Functions、Indexes 與 Constraints。再比較 Table Row Counts、重要資料、Primary/Foreign Keys 與 Critical Queries。

Row Count 可以作為初步資料驗證，但不代表資料內容完全一致；正式移轉應加上 Data Integrity、Relationship 與關鍵業務查詢驗證。

投影片 SQL 範例中的 `dbo.C*stomers` 含有多餘的 `*`，無法直接當作一般資料表名稱執行。請先確認範例資料庫實際的 Schema 與資料表名稱，再將下例中的識別字替換成實際名稱，分別在來源與目標執行：

```sql
SELECT COUNT(*) AS TotalRecords
FROM [schema_name].[table_name];
```

### 教學提醒

不要只看 Migration Status；Schema 與關鍵資料驗證、Application Query 都必須通過。

---

## Slide 28：常見資料庫移轉問題與 Troubleshooting

### 講解目標

建立依 Failed Stage、Logs 與 Connectivity 排除問題的流程。

### 講師講稿

常見問題包括 Connectivity、Firewall、DNS、Routing、Authentication、Missing Permissions、Unsupported Schema Objects、Incompatible SQL Features、Data Type Compatibility 與 Constraint Violations。

排錯時先識別失敗階段，再檢查 DMS Status、Error Messages、Source/Target Connectivity、Credentials、Permissions 與 Assessment Findings。修正後才重試支援的操作。

Connection Failure 與 Schema Compatibility Failure 應採不同處置方式，不要在原因未確認前反覆重新執行 Migration。

### 教學提醒

使用「階段定位 → 設定驗證 → 權限與網路 → Schema/Data 修正」的順序，避免盲目重試。

---

# Module 6：應用程式與資料庫整合

- 時間：20 分鐘
- 投影片：Slides 29–30

## Slide 29：將 ASP.NET Core 應用程式連接至 Azure SQL Database

### 講解目標

理解 Database Migration 後的 Connection Configuration 與 Application Validation。

### 講師講稿

完成 Database Migration 後，需要更新 ASP.NET Core Application 的 Database Configuration。建議使用 App Service Application Settings 管理設定，不要將 Credentials 寫入 Source Code。

Connection Configuration 至少包含 Server、Database、Encryption 與支援的 Authentication Method。部署或重啟 Application 後要驗證 Database Connectivity、主要資料查詢與 End-to-end Business Functions。

### 實務案例或教學引導

Connection String 可指定 `Server`、`Database`、`Encrypt` 與 `TrustServerCertificate`；實際認證仍應採 Lab 支援的方式配置，Production 環境則優先評估 Passwordless Authentication。

### 教學提醒

Day 3 會進一步導入 Microsoft Entra ID、Managed Identity 與 Passwordless Authentication。

---

## Slide 30：Azure SQL 連線設定、Networking 與 Configuration

### 講解目標

區分 Network Connectivity、Authentication、Authorization 與 DNS 配置。

### 講師講稿

Application 可成功存取 Azure SQL，需要正確的 Network Path、有效身份驗證與資料庫授權。Public Endpoint 可透過 Firewall Rules 限制來源；Private Connectivity 可評估 Azure SQL Private Endpoint、App Service VNet Integration 與 Private DNS。

App Service VNet Integration 處理 App Service 的 Outbound Connectivity；Azure SQL Private Endpoint 是 Azure SQL 資源的 Private Inbound Endpoint。兩者搭配時需確認 DNS、Routing 與防火牆。

Troubleshooting 要檢查 Server Name、Database Name、Network Connectivity、Firewall Rules、Authentication 與 Application Logs。

### 教學提醒

若 DNS 仍解析到 Public Endpoint，Private Endpoint 設定可能沒有被實際使用；安全性還需搭配 Least Privilege、Encryption 與 Credential 管理。

---

# Module 7：課程回顧與 Q&A

- 時間：10 分鐘
- 投影片：Slide 31

## Slide 31：Day 2 課程總結與重點回顧

### 講解目標

整合 Application Migration、Database Modernization、DMS 與 Application Integration。

### 講師講稿

Day 2 從 Application Assessment 與 Dependency Analysis 開始，接著比較 Azure SQL Database、Managed Instance 與 SQL Server on Azure VM，再練習使用 DMS Offline Migration 將 SQL Server 移至 Azure SQL Database；若採 BACPAC 替代流程，應清楚說明實際採用的方法與結果。

實作重點包括 Assessment、Schema Validation、Data Validation、Application Connectivity 與 Troubleshooting。Application Modernization 不只移動 Hosting，也包含 Database、Security、Deployment 與 Operations 的持續改善。

Day 3 將延伸到 Microsoft Entra ID、MSAL、Microsoft.Identity.Web、Managed Identity、Key Vault、GitHub Actions、Bicep、Azure Monitor 與 Application Insights。

### 教學提醒

課程結語：Day 1 完成 Application Hosting；Day 2 完成或準備 Database Migration；Day 3 將改善 Security、Automation 與 Monitoring。

### Q&A 引導問題

- Migration 與 Modernization 有何差異？
- 為何 Assessment 必須在 Migration 前完成？
- DMS 顯示 Completed 後，為何仍需 Validation？
- Azure SQL Database、Managed Instance 與 SQL Server on Azure VM 的決策差異是什麼？
- App Service VNet Integration 與 Azure SQL Private Endpoint 分別負責什麼？

---

# 教學時間配置

| Module | Slides | Duration |
|---|---|---:|
| 應用程式移轉基礎與規劃 | 1–9 | 45 分鐘 |
| GitHub Copilot 現代化實作 | 10–13 | 35 分鐘 |
| 資料庫現代化與 Azure SQL | 14–17 | 35 分鐘 |
| Azure Database Migration Service | 18–22 | 45 分鐘 |
| Hands-on Lab 2 | 23–28 | 50 分鐘 |
| 應用程式與資料庫整合 | 29–30 | 20 分鐘 |
| 課程回顧與 Q&A | 31 | 10 分鐘 |
| **Total** | **31 Slides** | **240 分鐘** |

# 講師準備事項

## Source SQL Server

- 安裝 LocalDB 與含 **Hybrid and Migration** 組件的 SSMS，並準備 `eshop.bacpac` 匯入本機範例資料庫。
- 確認 Integration Runtime 能連線來源；必要時準備可供其存取的 SQL Server。
- 確認 Sample Data 與 Migration Account Permissions。
- 預先確認 Assessment Findings 與任何已知 Compatibility Issue。

## Azure SQL Database

- 準備 Target Database、Logical SQL Server、Network Connectivity 與 Database Permissions。
- 預先測試 SQL Client Connection。
- 準備 Public 或 Private Connectivity 的示範環境。

## Azure Database Migration Service

- 確認訂用帳戶所需 Resource Provider、註冊權限與 DMS Offline Migration Workflow。
- 依實際情境確認是否需要 Self-hosted Integration Runtime。
- 預先完成 Migration Test，準備已完成的 Target Database 與 BACPAC 匯入替代方案，以應對時間不足或移轉等待。

## Application Integration

- 確認 Lab 2.1 的 ASP.NET Core Application 已部署至 App Service 且正常運作。
- 準備 Azure SQL Connection Configuration 與基本功能測試。
- 預先確認 Managed Identity 與 Passwordless Authentication 留到 Day 3 示範。

# 參考文件

- [Azure Database Migration Service Offline Migration Tutorial](https://learn.microsoft.com/data-migration/sql-server/database/database-migration-service)
- [Import a BACPAC File to Azure SQL Database](https://learn.microsoft.com/azure/azure-sql/database/database-import)
- [SQL Server to Azure SQL Database Assessment Rules](https://learn.microsoft.com/data-migration/sql-server/database/assessment-rules)
- [Self-hosted Integration Runtime for Database Migrations](https://learn.microsoft.com/data-migration/sql-server/self-hosted-integration-runtime)
- [Azure App Service Migration Assistant](https://learn.microsoft.com/azure/app-service/app-service-migration-assistant)
- [GitHub Copilot Modernization Quickstart for VS Code](https://learn.microsoft.com/dotnet/azure/migration/appmod/quickstart?pivots=vscode)
- [Modernize with Confidence Bootcamp](https://azure-samples.github.io/modernize-bootcamp/getting-started/)
