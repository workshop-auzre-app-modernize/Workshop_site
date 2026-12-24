# App Modernization for Azure
# Day 3：安全的應用程式現代化與 DevSecOps
## Speaker Notes

- 課程時間：4 小時（240 分鐘）
- 投影片數量：29 個內容頁（不含標題頁）
- 投影片編號：Slides 1–29 對應 `index.qmd` 中的二級標題；不含標題頁
- 目標對象：Developers、IT Professionals、DevOps Engineers、Solution Architects
- 課程程度：Beginner to Intermediate

本文件為獨立的講師講稿，對應 Day 3 的 `index.qmd`。

---

# Module 1：DevSecOps 簡介

- 時間：15 分鐘
- 投影片：Slides 1–2


## Slide 1：DevSecOps 與 Shift-Left Security 簡介

### 講解目標

建立 DevSecOps 與 Shift-Left Security 的共同語言。

### 講師講稿

Day 1 已將應用程式部署到 App Service，Day 2 也將資料庫移轉到 Azure SQL Database。今天要處理的不是重新部署一次，而是讓整套系統更容易安全地持續交付。DevSecOps 強調安全檢查不應只在上線前發生，而應融入需求、程式碼、建置、測試、部署與營運。Shift-Left 是盡早發現問題，並不代表 Runtime Monitoring 可以省略。

### 實務案例或教學引導

以開發者不小心提交 Connection String 密碼為例，Secret Scanning 能在較早階段發現問題；但正式環境仍須搭配權限控管與監控。

### 教學提醒

提醒學員：工具不是 DevSecOps 的全部。團隊責任、回饋機制與修正流程同樣重要。

---

## Slide 2：安全的軟體開發與部署生命週期（Secure SDLC）

### 講解目標

說明 Secure SDLC 的六個主要階段。

### 講師講稿

可以沿著 Plan、Code、Build、Test、Deploy、Operate 介紹各階段的安全工作。Plan 要定義身分與權限需求；Code 階段進行 Review 與 Secret Prevention；Build 與 Test 加入自動化檢查；Deploy 控制身分、Scope 與 Approval；Operate 持續蒐集 Telemetry 並回應事件。今天的 GitHub Actions、Managed Identity 與 Application Insights 分別對應這些階段。

### 實務案例或教學引導

請學員思考：如果程式通過 Unit Tests，是否代表它沒有過度授權或外洩 Secrets？答案是否定的。

### 教學提醒

安全檢查可能產生 False Positives，需要明確的例外處理與修正責任。

---

# Module 2：GitHub Actions CI/CD

- 時間：25 分鐘
- 投影片：Slides 3–7


## Slide 3：GitHub Actions 簡介

### 講解目標

認識 GitHub Actions 的 Workflow、Job、Step 與 Runner。

### 講師講稿

GitHub Actions 的 Workflow 以 YAML 定義，通常存放於 `.github/workflows/` 目錄。Event 觸發 Workflow，Workflow 包含 Jobs，而 Jobs 在 Runners 上執行 Steps。Variables 儲存一般設定，Secrets 用於敏感值。對 ASP.NET Core 而言，典型 CI 流程包括 Checkout、Restore、Build、Test 與 Publish；CD 則將產出部署到 App Service。

### 實務案例或教學引導

打開預先準備的 GitHub Repository，帶學員找到 Workflow File，並指出 workflow_dispatch 與 push 兩種觸發方式。

### 教學提醒

不要把 GitHub Actions 與 Azure DevOps Pipelines 混用。本課程以 GitHub Actions 為主要 CI/CD 平台。GitHub 會遮罩已註冊的 Secrets，但遮罩並非外洩防護保證；不要刻意輸出或轉換機密值。

---

## Slide 4：ASP.NET Core CI/CD 流程（概念）

### 講解目標

先掌握從取得原始碼到部署應用程式的順序。

### 講師講稿

依序說明 Checkout Repository、Setup .NET SDK、Restore Dependencies、Build and Test、Publish Application，以及 Deploy to Azure App Service。Build、Test 和 Publish 的產出仍需經過部署，才會更新 Web App。

GitHub Marketplace 提供現成 Actions，可以搭配 `dotnet` CLI，不需要將每個步驟都改寫成自行維護的 Shell 腳本；選用前仍應檢查來源與版本。

### 教學提醒

先講概念，再於下一頁對照實際 YAML；部署環境應與專案的目標 Runtime 相容。

---

## Slide 5：使用 GitHub Actions 建置與部署 ASP.NET Core 專案

### 講解目標

說明 ASP.NET Core 的 CI 與 CD 如何串接。

### 講師講稿

請學員觀察範例以 `workflow_dispatch` 或推送至 `main` 觸發，使用 `actions/checkout` 取得程式碼、`actions/setup-dotnet` 設定 .NET 10 SDK，再執行 `dotnet restore`、`build`、`test` 與 `publish`。範例中的 .NET SDK 版本必須與實際專案一致。

Build 成功並不表示應用程式已部署；部署階段還需要使用 OIDC 登入 Azure、取得正確 RBAC 授權，並以 Azure Web App Action 或 Azure CLI 發布 Publish Output。建議區分 Build 與 Deployment Jobs；若分開執行，需傳遞並取用 Build Artifact。投影片的 Build YAML 本身並不包含完整部署步驟。

### 實務案例或教學引導

讓學員在 GitHub Actions 的 Logs 中找出 Build 成功與 Deploy 成功的不同訊息。

### 教學提醒

示範 Workflow 為教學用簡化範例，實際專案應明確指定 Project 或 Solution Path，並確認有可執行的測試專案。Publish Profile 是另一種部署方式，但涉及 Basic Authentication 與長期敏感資訊，應優先評估 OIDC。

---

## Slide 6：OIDC Workload Identity Federation 安全部署 Azure：概念解說

### 講解目標

解釋 GitHub OIDC Federation 如何取代長期有效的部署密碼。

### 講師講稿

傳統 Pipeline 常把 Client Secret 放進 GitHub Secrets。OIDC Federation 改為讓 GitHub Actions 請求短期 OIDC Token，再向 Microsoft Entra ID 交換 Azure Access Token。Entra ID 根據 Federated Credential 的 Issuer、Subject 與 Audience 驗證信任關係；這些值必須符合設定。Workflow 中的 `id-token: write` 只是允許請求 Token，`contents: read` 用於讀取 Repository；真正的 Azure 資源操作仍受 Azure RBAC 約束。

投影片以 App Service Deployment Center 建立或使用 User-Assigned Managed Identity，並設定 Federated Credential 與部署授權；Workflow 再由 `azure/login` 使用 Client ID、Tenant ID 與 Subscription ID 登入。此部署身分與後續 Lab 用來存取 SQL、Key Vault 的 App Service System-Assigned Identity 是不同用途。

### 實務案例或教學引導

對比 GitHub Repository Branch、Environment 與 Azure Role Assignment，說明即使取得 Token，也不應擁有整個 Subscription 的 Owner 權限。

### 教學提醒

Client ID、Tenant ID 與 Subscription ID 是識別資訊，不等於 Client Secret；仍應使用適當的 GitHub Variables 或 Secrets 管理。

---

## Slide 7：OIDC Workload Identity Federation 安全部署 Azure：操作步驟說明

### 講解目標

說明如何透過 App Service Deployment Center 設定 GitHub Actions OIDC 部署。

### 講師講稿

在 Web App 的 **Deployment Center** 選擇 GitHub，依提示授權 Azure 存取 GitHub，並選擇 Organization、Repository 與 Branch。選擇新增 Workflow，Authentication type 選 **User-assigned identity**；視權限建立或選用既有身分，預覽設定後按 **Save**。

設定完成後，檢視 GitHub Repository 新增的 Workflow Commit、`AZURE_CLIENT_ID`、`AZURE_TENANT_ID`、`AZURE_SUBSCRIPTION_ID`，以及 Azure 中 User-Assigned Managed Identity 的 Federated Credential 與適當的 App Service RBAC。確認信任的 Repository、Branch 或 Environment 與實際 Workflow 一致，再觀察 Actions 執行與部署結果。

### 教學提醒

此操作會授權 GitHub 存取、修改 Repository 並設定 Azure 權限；應使用已核准的練習環境。若缺少建立身分或指派角色的權限，請管理員預先準備身分；Branch Protection 也可能要求以受審核方式加入 Workflow。介面依 Portal 版本可能不同。

---

# Module 3：Infrastructure Automation with Bicep

- 時間：15 分鐘
- 投影片：Slides 8–9


## Slide 8：使用 Azure Bicep 實現 Infrastructure Automation

### 講解目標

回顧 Bicep 的 Declarative IaC 核心概念。

### 講師講稿

Day 1 已經介紹 Bicep，這一頁只需快速複習 Parameters、Resources、Modules 與 Outputs。Bicep 描述希望 Azure Resource Manager 建立或更新的資源狀態。範例建立 App Service Plan，但不代表已完成 Web App 與 Application Deployment。提醒學員 IaC 有助於重複建立環境、Code Review 與減少 Configuration Drift。

### 實務案例或教學引導

展示相同 Bicep Template 透過不同 Parameters 建立 Development 與 Test 環境的概念。

### 教學提醒

不安排 Bicep 專屬 Lab，避免超過既定的 15 分鐘章節時間。投影片程式碼中的 `#` 註解與行號標記不宜直接複製至 Bicep；實作時使用 Bicep 支援的 `//` 或 `/* ... */` 註解。

---

## Slide 9：整合 Azure Bicep 與 GitHub Actions 基礎架構部署

### 講解目標

說明 GitHub Actions 如何執行 Bicep Deployment。

### 講師講稿

Infrastructure Pipeline 可以先 Checkout Repository，透過 OIDC 登入 Azure，再驗證與部署 Bicep Template，檢查 Outputs 後部署 Application Code。Application Build 可在適當情況下與基礎架構部署分開或並行，但應確保目標資源已就緒才部署程式。應特別區分 Azure Resource Manager Deployment 與 Web App Code Deployment：兩者雖然能放在同一條 Workflow，但執行目標不同。

### 實務案例或教學引導

展示 infra/main.bicep 與 .github/workflows/deploy.yml 的對應位置，並指出 Resource Group、Parameters 與部署身分。

### 教學提醒

投影片第一段 CLI 使用 Resource Group 範圍的 `az deployment group create`；後面的 Workflow 範例則使用 Subscription 範圍的 `az deployment sub create`。兩者需要相容的 Template Target Scope、權限與參數，不能直接互換；範例中的 `LOCATION` 也需事先設定。範例依賴 `bicep-whatif` Job，完整 Workflow 必須另行定義該 Job 與 OIDC 權限。正式環境建議加入 What-if、Review 與適當的 Approval。

---

# Module 4：Microsoft Entra ID 基礎

- 時間：30 分鐘
- 投影片：Slides 10–12


## Slide 10：Microsoft Entra ID 簡介

### 講解目標

建立 Microsoft Entra ID、Tenant、Application Registration 與 Service Principal 的基本概念。

### 講師講稿

Microsoft Entra ID 是 Identity Provider。Tenant 是組織的身分邊界；App Registration 定義應用程式的身分設定；Service Principal 是應用程式在特定 Tenant 中的實例。Authentication 是確認身分，Authorization 是判斷能做什麼。今天要處理的三條身分路徑分別是使用者登入 Web App、Web App 存取 Azure Services，以及 GitHub Actions 部署 Azure。

### 實務案例或教學引導

用同一個 ASP.NET Core App 對照三種不同的 Identity，不要讓學員把登入使用者與 App Service Managed Identity 當成同一個身分。

### 教學提醒

Microsoft Entra ID 與 Azure RBAC 的授權範圍不同；SQL Database 還需要自己的 Database Permissions。

---

## Slide 11：現代化身分驗證：OAuth 2.0 與 OpenID Connect（OIDC）

### 講解目標

區分 OAuth 2.0 Authorization 與 OpenID Connect Authentication。

### 講師講稿

OAuth 2.0 主要用於授權應用程式存取受保護資源，Access Token 具有特定 Audience 與 Permissions。OpenID Connect 在 OAuth 2.0 基礎上增加使用者登入所需的 ID Token。對 Web App 而言，使用者先被導向 Microsoft Entra ID，完成登入後應用程式驗證回應並建立本身的 Session。不能把 ID Token 當成呼叫 API 的 Access Token。

### 實務案例或教學引導

用 Browser、ASP.NET Core App、Microsoft Entra ID 三個角色口頭走一次登入流程。

### 教學提醒

Token Validation 包含 Issuer、Audience、Signature 與 Lifetime；不能只解碼 Token 就視為驗證完成。

---

## Slide 12：Microsoft Entra Application Registration 與 API Permissions

### 講解目標

理解 App Registration 的必要設定與權限風險。

### 講師講稿

建立 ASP.NET Core Web App 的 App Registration 時，要確認 Tenant ID、Client ID、Supported Account Types、Web Platform 與 Redirect URI。CallbackPath 例如 /signin-oidc，必須與部署網址及實際 Middleware 設定一致。API Permissions 與 Consent 應依實際需求配置，並不是所有登入情境都需要額外的 Microsoft Graph Permissions。

### 實務案例或教學引導

比較本機 HTTPS Redirect URI 與 App Service HTTPS Redirect URI，說明為什麼登入後可能出現 Redirect URI Mismatch。

### 教學提醒

需要具備 App Registration 管理權限的帳號；授課前應預先準備，避免學員被 Tenant Policy 阻擋。

投影片提到以 Azure AD B2C 支援外部身分；此服務自 2025 年 5 月 1 日起不再向新客戶提供購買。新客戶應依情境評估 Microsoft Entra External ID，既有 B2C 客戶則依官方文件與現行支援狀態規劃；不要將 B2C 說成唯一方式。

---

# Module 5：Microsoft Authentication Library

- 時間：35 分鐘
- 投影片：Slides 13–15


## Slide 13：Microsoft Authentication Library（MSAL）簡介

### 講解目標

解釋 MSAL 的 Token Acquisition 與 Token Caching 功能。

### 講師講稿

MSAL 是 Microsoft Authentication Library，協助應用程式取得與快取 Microsoft Identity Platform 的 Tokens。Microsoft.Identity.Web 建立在相關身分驗證元件上，簡化 ASP.NET Core Web App 與 API 的整合；Microsoft.Identity.Web.UI 則提供可整合的登入與登出 UI。對使用者登入，主要介紹 OpenID Connect；若要呼叫下游 Protected API，才需要進一步處理 Access Token Acquisition 與 Cache。舊版 ADAL 應依官方遷移指引評估轉換至 MSAL。

### 實務案例或教學引導

問學員：登入成功後，是否一定需要取得 Microsoft Graph Access Token？如果應用程式只需建立登入 Session，答案是不一定。

### 教學提醒

MSAL 與 Managed Identity 是互補技術；不要將 MSAL 說成 Managed Identity 的替代品。

---

## Slide 14：在 ASP.NET Core 中整合 Microsoft.Identity.Web

### 講解目標

說明 ASP.NET Core 的 Microsoft.Identity.Web Configuration。

### 講師講稿

先安裝 Microsoft.Identity.Web 套件，並確認 appsettings.json 中 AzureAd 的 Instance、TenantId、ClientId 與 CallbackPath。接著在 Program.cs 註冊 Authentication 與 Authorization Services。要提醒學員範例只列出必要片段，完整應用程式還需要正確的 Middleware Ordering、Routes 與 Protected Pages。若要使用預建的 Sign-in UI，可能還需要 Microsoft.Identity.Web.UI 的設定。

### 實務案例或教學引導

對照投影片的 JSON 與 C# 程式碼，指出哪個設定與 App Registration 的 Client ID 對應。

### 教學提醒

不要將 Client Secret 寫死在程式碼或提交至 Repository；若應用程式的登入流程需要用戶端認證，應依實際設定安全管理 Secret 或 Certificate。投影片 JSON 範例中的 `//` 是教學註解，複製到嚴格 JSON 檔案時應移除註解。

---

## Slide 15：用 Microsoft.Identity.Web 實作 Microsoft Entra ID 使用者身分驗證

### 講解目標

引導學員理解實際 User Sign-in 與 Protected Page。

### 講師講稿

ASP.NET Core 透過 AddMicrosoftIdentityWebApp 設定 OpenID Connect。UseAuthentication 需要在 UseAuthorization 前執行，受保護頁面可以使用 Authorize Attribute。示範未登入使用者被導向登入流程，登入後可以存取頁面，再示範 Sign-out。部署至 App Service 時，務必確認 Redirect URI、HTTPS 與 CallbackPath。

### 實務案例或教學引導

先測試未登入狀態，再以準備好的測試使用者登入，最後檢查應用程式是否建立 Session。

### 教學提醒

本頁的 User Authentication 不等於 Azure SQL Database 的 Workload Authentication。投影片只示範註冊與 Middleware；需另外設定受保護頁面、登入／登出路由與相關 UI，不能假設範例程式碼本身已完成這些功能。

---

# Module 6：Managed Identity 與 Passwordless Authentication

- 時間：35 分鐘
- 投影片：Slides 16–21


## Slide 16：Azure Managed Identity 簡介

### 講解目標

說明 Managed Identity 如何避免管理長期有效的 Workload Credentials。

### 講師講稿

Managed Identity 是 Azure-hosted Workload 在 Microsoft Entra ID 中使用的身分。App Service 啟用 Managed Identity 後，可使用支援的 SDK 或 Client Library 取得目標服務 Token。這降低了將 Database Password 或 Key Vault Credential 寫入 Application Code 的需求。不過 Managed Identity 只解決身分取得問題，目標服務仍需授予適當權限。

### 實務案例或教學引導

展示 App Service Identity 設定頁面，指出 Principal ID 與 System-Assigned Identity 的狀態。

### 教學提醒

Managed Identity 不是讓所有 Azure Resources 自動互相信任；需要分別設定授權與網路。

---

## Slide 17：System-Assigned 與 User-Assigned Managed Identity 比較

### 講解目標

比較 System-Assigned 與 User-Assigned Managed Identity。

### 講師講稿

System-Assigned Identity 與 Azure Resource 的生命週期綁定，適合單一 App Service；User-Assigned Identity 是獨立 Resource，可指派給多個 Workloads，適合需要共用身分或獨立管理生命週期的情境。兩者都需要在目標服務授權。本課程採用 System-Assigned，減少 Lab 設定步驟。

### 實務案例或教學引導

假設有三個 Web Apps 需要相同權限，可討論是否採用共用 User-Assigned Identity，以及共用身分可能增加的權限影響範圍。

### 教學提醒

選擇 Identity 類型時，除了方便，也要評估 Least Privilege 與權限稽核需求。

---

## Slide 18：Recap：Azure 身分識別技術比較

### 講解目標

區分 Entra ID Application、Service Principal 與 Managed Identity。

### 講師講稿

Entra ID Application 是應用程式的身分定義，包含驗證與應用程式設定；Service Principal 是應用程式在特定 Tenant 中的身分，可用於授權。Managed Identity 則是由 Azure 管理認證的特殊 Service Principal，不需要為它自行建立 App Registration 或管理長期 Secret。

再對照 System-Assigned 與 User-Assigned：前者與資源生命週期綁定，後者可獨立存在並指派給多個支援的資源。Azure RBAC 指派給實際的身分，例如 Service Principal 或 Managed Identity，而不是直接指派給 Application Definition。

### 教學提醒

Application Object、Service Principal 與 Managed Identity 具有不同生命週期；檢查及移除任一物件前，先確認相依的授權與工作負載。

---

## Slide 19：Azure Identity best practices

### 講解目標

依工作負載、執行位置與身分生命週期選擇適當身分。

### 講師講稿

Web App 的使用者登入需要 App Registration；Azure 上的應用程式存取 Key Vault、Storage 或 Azure SQL，優先評估 Managed Identity。若多個 Workloads 確有共用權限的需求，可考慮 User-Assigned Managed Identity，但必須評估共用身分的影響範圍。

GitHub Actions 等 Azure 外部 CI/CD 工作負載可使用 Workload Identity Federation，避免保存長期憑證。投影片的 Deployment Center 示範使用具 Federated Credential 的 User-Assigned Managed Identity；也可依治理需求使用具有 Federation 的 App Registration／Service Principal。

### 教學提醒

速查表是起點，不代表共用身分或擴大權限是預設選項；應以最小權限、可稽核性與實際執行環境決定。

---

## Slide 20：針對 Azure SQL DB 使用 Passwordless Authentication

### 講解目標

理解 Azure SQL Passwordless Authentication 的完整前提。

### 講師講稿

首先在 App Service 啟用 Managed Identity，接著確認 Azure SQL Logical Server 已設定 Microsoft Entra Administrator。具有適當權限的管理者在 Target Database 建立對應的 External Provider User，並授予應用程式必要的 Database Roles 或精細權限。Application 使用支援 Microsoft Entra Authentication 的 Microsoft.Data.SqlClient 連線。Connection String 可以指定 Active Directory Managed Identity，但不再包含 SQL Password。

### 實務案例或教學引導

展示 CREATE USER FROM EXTERNAL PROVIDER 的用途，再以 SELECT 驗證 Database Access。

### 教學提醒

範例中的 db_datawriter 僅適合需要寫入的應用程式；只讀應用程式不應取得多餘權限。

---

## Slide 21：MSAL、Managed Identity 與 GitHub OIDC 登入比較

### 講解目標

讓學員清楚區分三條 Identity Trust Boundaries。

### 講師講稿

第一條是 User 到 ASP.NET Core Web App，使用 Entra ID 與 Microsoft.Identity.Web。第二條是 App Service 到 Azure SQL 或 Key Vault，使用 Managed Identity。第三條是 GitHub Actions 到 Azure，使用 OIDC Workload Identity Federation。這三種流程的 Token、Audience、Identity 與 Authorization 都不同。使用者登入成功，不會自動賦予 App Service 對資料庫的權限。

### 實務案例或教學引導

用一個實務問題測驗：若 GitHub Actions Deployment 成功，是否表示使用者可以登入 Web App？不一定，因為兩者是不同的 Authentication Flow。

### 教學提醒

每個 Boundary 都需要驗證 Identity、Authorization、Network Connectivity 與必要的 Token Audience。

---

# Module 7：Azure Key Vault

- 時間：20 分鐘
- 投影片：Slides 22–23


## Slide 22：Azure Key Vault 簡介

### 講解目標

介紹 Key Vault 的 Secrets、Keys 與 Certificates。

### 講師講稿

Azure Key Vault 可集中管理 Secrets、Cryptographic Keys 與 Certificates。對本課程的 ASP.NET Core App，使用示範 Secret 來說明如何避免將外部服務設定寫入 Repository。Key Vault 不會自動讓每個 Managed Identity 讀取所有 Secrets；必須設定 Azure RBAC 或相應 Access Control Model，並考慮 Network Restrictions 與 Logging。

### 實務案例或教學引導

展示 DemoSetting 這類非敏感示範 Secret 的名稱，強調正式課程不要顯示真正的 Production Credentials。

### 教學提醒

Managed Identity 能讓存取 Key Vault 時不必管理憑證，但 Key Vault 仍是 Secrets Store；若下游服務支援 Passwordless，優先避免使用 Secret。

---

## Slide 23：使用 Managed Identity 存取 Azure Key Vault

### 講解目標

說明 DefaultAzureCredential 與 SecretClient 的使用方式。

### 講師講稿

Application 使用 Azure.Identity 的 DefaultAzureCredential 與 Azure.Security.KeyVault.Secrets 的 SecretClient 讀取 Key Vault。Local Development 可能透過開發者登入身分取得 Token，部署到 App Service 後則可使用 Managed Identity。目標 Key Vault 必須授予 Secrets Read Permission。實際測試時要區分 Authentication Failure、Authorization Failure 與 Network Failure。

投影片也示範 `SecretClientOptions` 的重試設定，以及 Azure.Identity、Microsoft Entra ID 和 Key Vault 的 Token 流程。`DefaultAzureCredential` 會依環境尋找可用認證；確認實際使用的是預期身分，不要假設本機登入者與 App Service 的 Managed Identity 一定具有相同權限。

### 實務案例或教學引導

讓學員觀察 SecretClient 的 Vault URI、Secret Name 與 Credential，並測試有權限與無權限時的結果。

### 教學提醒

不應把 Secret Value 寫入 Application Logs，也不應在投影片上展示真實的 Production Secret。

---

# Module 8：Hands-on Lab 3

- 時間：45 分鐘
- 投影片：Slides 24–27


## Slide 24：Lab 3：安全應用程式架構與實作目標

### 講解目標

說明 45 分鐘 Lab 的可完成範圍。

### 講師講稿

Day 3 的 Lab 涵蓋 Entra User Sign-in、Managed Identity、Azure SQL Passwordless Connectivity、Key Vault 與執行已準備好的 GitHub Actions Deployment。建議在 45 分鐘內使用預先準備的 App Registration、SQL 管理權限、Key Vault、GitHub Federated Credential 與可部署的 Application Version，並視時間安排學員操作與講師示範。

使用 Actions 執行已準備的 Workflow，觀察 Checkout、Build、Test、Azure Login 與 Deploy；若支援 `workflow_dispatch`，可手動觸發。指出 OIDC 信任設定，完成後檢查 App Service 與 Application Health。投影片將此列為 Lab 目標，並沒有獨立的 GitHub Actions Lab 頁面。

### 實務案例或教學引導

開始前先展示 Day 1 的 App Service 與 Day 2 的 Azure SQL Database，說明今天是在同一個系統上加強 Security 與 Automation。

### 教學提醒

務必準備成功部署的備用環境，避免單一 Permission 或 Tenant Policy 問題讓整個 Lab 停滯。

---

## Slide 25：設定 ASP.NET Core 的 Microsoft Entra ID Authentication

### 講解目標

帶領學員驗證 Microsoft Entra User Sign-in。

### 講師講稿

使用預先建立的 App Registration，核對 Tenant ID、Client ID 與 Redirect URI。確認 ASP.NET Core Application 已整合 Microsoft.Identity.Web，然後測試未登入、登入成功與 Sign-out 的行為。若遇到錯誤，優先檢查 Redirect URI Mismatch、Tenant、Consent、Cookie 與 CallbackPath。

### 實務案例或教學引導

請學員使用測試帳號登入 Protected Page，並確認登入前後的畫面差異。

### 教學提醒

避免讓學員使用個人帳號修改共用 Tenant 的 Production App Registration。

---

## Slide 26：啟用 Managed Identity 與 Azure SQL Passwordless Connectivity

### 講解目標

示範 App Service Managed Identity 與 Azure SQL Database 授權。

### 講師講稿

在 App Service 啟用 System-Assigned Managed Identity 後，確認 Principal ID。再由具備權限的管理者建立 Azure SQL Database User，授予必要的 Database Permissions，更新 Connection Configuration，最後測試應用程式查詢或更新資料。要強調 Passwordless 並非跳過 Authentication，而是改用 Microsoft Entra Token。

### 實務案例或教學引導

對比原本 Day 2 的 SQL Password Connection String 與 Day 3 的 Managed Identity Connection String。

### 教學提醒

Network Connectivity、Authentication 與 Database Authorization 是三個獨立檢查點。

---

## Slide 27：在 ASP.NET Core 中整合 Azure Key Vault

### 講解目標

帶領學員驗證 Managed Identity 存取 Key Vault。

### 講師講稿

使用預先準備的 Key Vault 與 DemoSetting Secret。確認 App Service Managed Identity 已獲得適當 Secrets Read Permission，Application 透過 DefaultAzureCredential 與 SecretClient 取得設定值。若失敗，檢查 Vault URI、Secret Name、Permissions 與 Network Restrictions。

### 實務案例或教學引導

在畫面上顯示讀取成功的狀態，而非直接顯示 Secret Value。

### 教學提醒

不要把真正的機密值寫進 Logs、Screenshots 或課程 Repo。

---

# Module 9：Application Monitoring 與 Q&A

- 時間：20 分鐘
- 投影片：Slides 28–29


## Slide 28：使用 Azure Monitor 與 Application Insights 監控應用程式

### 講解目標

介紹 Azure Monitor 與 Application Insights 的觀測能力。

### 講師講稿

Azure Monitor 提供 Metrics、Logs 與 Alerts；Application Insights 用於觀察 Application Requests、Dependencies、Exceptions 與 Performance。講師可展示 Requests 與 Failures，若已完成 Instrumentation，也可以展示 Azure SQL Dependency Telemetry。使用 Kusto Query Language（KQL）查詢所選 Application Insights 或 Log Analytics Workspace 的 Telemetry，並依實際資料表與欄位調整查詢。應強調 Observability 不等於單純收集 Logs，還要能回答使用者體驗、效能與故障原因等問題。

### 實務案例或教學引導

示範一次正常 Request 與一次受控的測試錯誤，觀察 Telemetry 的差異。

### 教學提醒

Telemetry 需要正確的 Instrumentation 與 Configuration，不能假設所有資料會自動完整出現。

---

## Slide 29：最終應用程式現代化架構與課程總結

### 講解目標

整合三天的 Application Modernization Journey。

### 講師講稿

回顧 Day 1 的 ASP.NET Core on App Service，Day 2 的 Azure SQL Database Migration，以及 Day 3 的 Entra User Sign-in、Managed Identity、Key Vault、GitHub Actions、Bicep 與 Application Insights。最重要的架構觀念是把 User Identity、Workload Identity 與 CI/CD Identity 分開，並對每條 Trust Boundary 設定適當權限。最後提醒學員 Modernization 是持續改善，而不是單次搬遷。

### 實務案例或教學引導

建議提問：Passwordless 是否代表不需要 Authorization？為什麼 GitHub OIDC 與使用者登入不是同一件事？如何確認部署後的 Application Health？

### 教學提醒

預留 Q&A，並鼓勵學員回到自己的應用程式辨識下一個 Modernization Improvement。

---

# Day 3 Speaker Notes 使用建議

## 教學時間配置

| Module | Slides | Duration |
|---|---|---:|
| DevSecOps 簡介 | 1–2 | 15 分鐘 |
| GitHub Actions CI/CD | 3–7 | 25 分鐘 |
| Infrastructure Automation with Bicep | 8–9 | 15 分鐘 |
| Microsoft Entra ID 基礎 | 10–12 | 30 分鐘 |
| Microsoft Authentication Library | 13–15 | 35 分鐘 |
| Managed Identity 與 Passwordless Authentication | 16–21 | 35 分鐘 |
| Azure Key Vault | 22–23 | 20 分鐘 |
| Hands-on Lab 3 | 24–27 | 45 分鐘 |
| Application Monitoring 與 Q&A | 28–29 | 20 分鐘 |
| Total | 29 Slides | 240 分鐘 |

## 講師準備事項

### Microsoft Entra ID

- 準備可用的 Tenant、App Registration 與測試使用者。
- 確認 Redirect URI、Consent 與必要的管理權限。

### Azure App Service 與 Azure SQL Database

- 確認 Day 1 與 Day 2 的 Application 和 Database 正常運作。
- 預先設定或準備 Managed Identity、Database Principal 與 Permissions。

### Azure Key Vault

- 準備測試用 Vault 與 DemoSetting Secret。
- 驗證 Managed Identity 的 Secrets Read Permission。

### GitHub Actions 與 Bicep

- 準備 GitHub Repository、Workflow 與 Bicep Template。
- 確認 Deployment Center 操作所需的 GitHub Repository 寫入及 Azure 身分／RBAC 設定權限。
- 驗證 OIDC Federated Credential 的 Repository、Branch 或 Environment、Azure RBAC 與 Deployment Workflow。

### Application Monitoring

- 預先設定 Application Insights Instrumentation。
- 準備可供展示的 Requests、Failures 與 Dependencies Telemetry。

### Lab 時間控制

- 45 分鐘 Lab 以預先設定的資源為基礎。
- 準備 Instructor-led Demo 與成功部署的備用環境。
- 避免讓所有學員從零建立完整的 Identity 與 Network Configuration。

## 參考文件

- [Microsoft.Identity.Web ASP.NET Core Sign-in Quickstart](https://learn.microsoft.com/entra/msidweb/getting-started/quickstart-webapp)
- [App Service Managed Identity to Azure SQL Database](https://learn.microsoft.com/azure/app-service/tutorial-connect-msi-sql-database)
- [GitHub Actions OIDC Authentication to Azure](https://learn.microsoft.com/azure/developer/github/connect-from-azure-openid-connect)
- [GitHub Actions Deployment to Azure App Service](https://learn.microsoft.com/azure/app-service/deploy-github-actions)
- [App Service Deployment Center](https://learn.microsoft.com/azure/app-service/deploy-continuous-deployment)
- [Azure AD B2C Overview and Availability](https://learn.microsoft.com/azure/active-directory-b2c/overview)
- [Microsoft Entra External ID](https://learn.microsoft.com/entra/external-id/)
- [Azure SQL Passwordless Migration](https://learn.microsoft.com/azure/azure-sql/database/azure-sql-passwordless-migration)
- [Key Vault and Azure Web App Tutorial](https://learn.microsoft.com/azure/key-vault/general/tutorial-net-create-vault-azure-web-app)
