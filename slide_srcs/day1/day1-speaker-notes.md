# App Modernization for Azure
# Day 1：Azure 基礎與應用程式現代化
## Speaker Notes

**課程時間：** 4 小時（240 分鐘）  
**投影片數量：** 41 頁  
**目標對象：** Developers、IT Professionals、DevOps Engineers、Solution Architects  
**課程程度：** Beginner to Intermediate

---

# Module 1：Microsoft Azure 簡介

**時間：40 分鐘**  
**投影片：Slides 1–10**

## Slide 1：什麼是 Microsoft Azure？

### 講解目標

讓學員理解 Azure 是什麼，以及企業為什麼選擇 Cloud Computing。

### 講師講稿

Microsoft Azure 是 Microsoft 提供的 Cloud Computing Platform。

傳統企業通常需要自行購買伺服器、儲存設備及網路設備，並負責安裝、設定及維護。

採用 Azure 後，企業可以透過 Cloud Services 取得所需的 Computing、Storage、Networking 與 Database Resources，而不必自行建置所有實體基礎設施。

不過，使用 Azure 並不代表企業完全不需要管理 IT 系統。

實際的管理責任取決於所選擇的 Cloud Service Model。

例如：

- 使用 Azure Virtual Machines，仍需要管理作業系統及應用程式。
- 使用 Azure App Service，Azure 會管理底層 Hosting Platform。
- 使用 Azure SQL Database，Azure 會負責許多資料庫平台管理工作。

### 實務案例

假設企業需要部署新的 ASP.NET Core Web Application。

傳統部署方式可能需要：

1. 採購 Windows Server。
2. 安裝 Operating System。
3. 安裝 IIS 與 .NET Runtime。
4. 設定 Networking 與 Firewall。
5. 部署 Application。
6. 持續管理 Server Updates。

使用 Azure App Service，可以減少許多 Infrastructure Management 工作。

### 教學提醒

強調 Cloud Computing 的核心價值不只是降低成本，而是：

- Agility
- Scalability
- Reliability
- Operational Efficiency

Cloud 並不保證在所有情境下都比 On-premises 便宜。

---

## Slide 2：On-premises 與 Azure

### 講解目標

透過架構圖比較自行管理資料中心與使用 Azure 雲端服務的差異。

### 講師講稿

請學員觀察圖中 On-premises 與 Azure 的資源配置。On-premises 環境通常由組織自行採購、管理伺服器、儲存設備及網路；在 Azure 上則可依需求使用雲端資源，並依服務模型分擔管理工作。

雲端並不代表管理責任消失，而是可以依工作負載選擇適當的服務，把部分基礎設施維運交由服務供應商處理。

### 教學提醒

接著用 IaaS、PaaS、SaaS 說明責任如何隨服務模型改變，不要把這張圖解讀成所有工作都由 Azure 負責。

---

## Slide 3：雲端運算與服務模型：IaaS、PaaS、SaaS

### 講解目標

讓學員理解 IaaS、PaaS 與 SaaS 的差異，以及 Shared Responsibility Model。

### 講師講稿

Cloud Computing 通常分成三種主要服務模型。

**IaaS（Infrastructure as a Service）**

雲端供應商提供 Virtual Machines、Storage 與 Networking。

使用者仍需要管理：

- Operating System
- Runtime
- Middleware
- Applications
- Application Data

Azure Virtual Machines 是典型的 IaaS。

**PaaS（Platform as a Service）**

雲端供應商進一步管理 Operating System 與 Hosting Platform。

使用者主要專注於：

- Application Code
- Application Configuration
- Application Data
- Access Control

Azure App Service 是典型的 PaaS。

**SaaS（Software as a Service）**

使用者直接使用完整的 Software Application。

例如 Microsoft 365。

### Shared Responsibility Model

需要強調：

Cloud Provider 與 Customer 的管理責任會依照服務模型而改變。

即使使用 PaaS 或 SaaS，Customer 仍需要管理適當的：

- Identity
- Access Permissions
- Data Protection
- Application Configuration

### 實務案例

以 ASP.NET Core 應用程式為例：

- Azure VM：自行管理 IIS、OS Updates 與 Application。
- Azure App Service：主要管理 Application 與 Configuration。
- SaaS：直接使用既有軟體服務，不自行部署 ASP.NET Core Application。

### 教學提醒

這是整個 App Modernization Workshop 的重要基礎。

Day 1 選擇 Azure App Service，就是希望學員理解從傳統 Hosting Model 轉向 PaaS 的價值。

---

## Slide 4：Shared Responsibility Model

### 講解目標

用責任分工圖強化 IaaS、PaaS、SaaS 的管理責任差異。

### 講師講稿

帶學員從圖中比較不同服務模型下，Customer 與 Cloud Provider 各自管理的範圍。越接近 SaaS，供應商管理的服務層通常越多；但 Customer 仍須妥善管理帳戶、存取權限、資料及設定。

### 教學提醒

可請學員用 Azure VM、App Service、Microsoft 365 各舉一例，說明哪些責任仍由使用者承擔。

---

## Slide 5：Azure 全球基礎架構：Regions 與 Availability Zones

### 講解目標

理解 Azure Region、Availability Zone，以及 Region Selection 的基本原則。

### 講師講稿

Azure 的服務部署在全球不同的 Geographic Regions。

當我們建立 Azure Resource 時，通常需要選擇部署 Region。

Region Selection 會影響：

- Network Latency
- Data Residency
- Service Availability
- Disaster Recovery
- Cost

例如，如果應用程式主要服務台灣使用者，可以優先評估距離使用者較近、符合資料存放需求，且支援所需服務的 Azure Region。

但不能只根據地理距離決定 Region。

還需要確認：

1. 所需 Azure Service 是否在該 Region 提供。
2. 是否支援所需的 Pricing Tier。
3. 是否符合資料存放及法規要求。
4. 是否符合 Availability 與 Disaster Recovery 需求。

### Availability Zone

Availability Zone 是 Region 內具備獨立基礎設施的資料中心群組。

主要目的是降低單一資料中心故障對應用程式的影響。

需要區分：

- Region：地理部署區域。
- Availability Zone：Region 內的獨立故障隔離單位。
- Region Pairing：部分 Azure Regions 之間的配對關係。

### 教學提醒

不是所有 Azure Services 都支援 Availability Zones。

即使服務支援，也可能受到 Region、SKU 或 Deployment Configuration 限制。

不要讓學員誤以為只要部署到 Azure，就自動具備 Zone Redundancy。

---

## Slide 6：Azure Availability Zones

### 講解目標

使用區域架構圖說明 Availability Zone 的隔離目的，以及它與 Region 的關係。

### 講師講稿

請學員辨認同一個 Region 內的不同 Availability Zones。各 Zone 具備獨立的電力、冷卻及網路基礎設施，可協助降低單一資料中心故障的影響。

### 教學提醒

Zone redundancy 仍取決於服務、Region、SKU 與部署設定；單純選擇一個 Region 並不會自動啟用跨 Zone 保護。

---

## Slide 7：Azure 資源組織架構

### 講解目標

理解 Management Group、Subscription、Resource Group 與 Resource 的階層關係。

### 講師講稿

Azure 使用階層式架構管理 Cloud Resources。

最上層可以使用 Management Groups，集中管理多個 Subscriptions。

Subscription 是 Azure Resource Management、Access Control 與 Billing 的重要邊界。

Resource Group 則是用來組織相關 Azure Resources 的邏輯容器。

例如，一個 ASP.NET Core Application 可能需要：

- App Service Plan
- Web App
- Azure SQL Database
- Key Vault
- Application Insights

這些 Resources 可以依照管理需求放在同一個或不同的 Resource Groups。

### Azure Resource Manager

Azure Resource Manager，簡稱 ARM，是 Azure 的 Resource Management 與 Deployment Service。

不論使用：

- Azure Portal
- Azure CLI
- Azure PowerShell
- Azure Bicep

最終都會透過 Azure Resource Manager 管理 Azure Resources。

### 實務案例

本課程將建立：

`rg-appmodernization-dev`

並在其中部署 Day 1 的 App Service Resources。

Day 2 與 Day 3 則逐步加入 Database、Identity 與 Monitoring 相關服務。

### 教學提醒

Resource Group 不是 Network Boundary。

同一個 Resource Group 中的 Resources：

- 不一定在同一個 Region。
- 不一定在同一個 VNet。
- 不一定具有相同的 Network Security Configuration。

Resource Group 主要是 Resource Management Boundary。

---

## Slide 8：Azure Resource Manager（ARM）

### 講解目標

說明 ARM 是 Azure 資源部署與管理的共同管理層，並連結 Portal、CLI、PowerShell 與 IaC 工具。

### 講師講稿

圖中同時呈現資源階層與 ARM。無論透過 Azure Portal、Azure CLI、Azure PowerShell、Bicep 或 Terraform 操作資源，請把 ARM 理解為承接 Azure Resource Management 請求的服務，而不是另一個要部署的應用程式。

### 教學提醒

Bicep 是描述 Azure Infrastructure 的語言；實際資源部署與管理由 ARM 處理。

---

## Slide 9：Azure 資源管理與治理基礎

### 講解目標

讓學員理解 Azure Governance 的目的，以及常見治理工具。

### 講師講稿

企業採用 Azure 時，不只是要能建立 Resources，也必須確保 Resources 符合組織規範。

例如：

- 哪些人可以建立 Virtual Machines？
- 哪些 Regions 允許部署？
- 是否必須使用特定 Tags？
- 如何避免重要 Resources 被意外刪除？
- 如何追蹤不同部門的 Azure Costs？

Azure 提供多種 Governance Services。

**Azure RBAC**

控制誰可以對 Azure Resources 執行哪些操作。

**Azure Policy**

用來評估及強制執行組織的 Resource Configuration Rules。

**Resource Locks**

協助避免 Resources 被意外刪除或修改。

**Tags**

協助分類 Resources，例如：

- Environment
- Department
- Project
- CostCenter

**Azure Cost Management**

協助分析與追蹤 Azure Spending。

### 實務案例

企業可以要求所有 Production Resources 必須包含：

- Environment = Production
- Department = IT
- CostCenter = 1001

### 教學提醒

Azure RBAC 與 Azure Policy 的用途不同。

- RBAC：控制誰能執行操作。
- Policy：控制或評估 Resources 是否符合規範。

---

## Slide 10：Azure Governance

### 講解目標

透過治理示意圖回顧 Azure RBAC、Policy、Tags、Resource Locks 與成本管理的不同用途。

### 講師講稿

請學員從圖中找出治理涵蓋的面向：存取控制、資源規範、資源保護、分類及成本管理。這些工具可以搭配使用，協助組織在不同層級落實治理。

### 教學提醒

再次區分 RBAC（誰能執行哪些操作）與 Policy（資源是否符合規範）；兩者並不能互相取代。

---

# Module 2：Azure 核心服務

**時間：40 分鐘**  
**投影片：Slides 11–17**

## Slide 11：Azure Compute 服務概觀

### 講解目標

介紹 Azure 的主要 Compute Services，並理解不同服務適合的 Application Workloads。

### 講師講稿

Azure 提供多種 Compute Services。

沒有任何一種 Compute Service 適合所有 Application Workloads。

**Azure Virtual Machines**

適合需要控制 Operating System 或特殊 Runtime Configuration 的應用程式。

**Azure App Service**

適合一般 Web Applications 與 REST APIs。

**Azure Container Apps**

適合 Containerized Applications、Microservices 與 Background Processing。

**Azure Kubernetes Service（AKS）**

適合需要 Kubernetes Orchestration 的 Workloads。

**Azure Functions**

適合 Event-driven Applications 與 Serverless Processing。

### 實務案例

假設企業有三種應用程式：

1. ASP.NET Core MVC Website
2. Containerized Microservices
3. 每天執行一次的資料處理工作

可能分別評估：

1. Azure App Service
2. Azure Container Apps 或 AKS
3. Azure Functions

### 教學提醒

避免讓學員認為 AKS 一定比 App Service 更現代化。

Hosting Service 的選擇應該根據實際需求，而不是技術複雜度。

---

## Slide 12：Compute Service Decision Flow

### 講解目標

使用決策流程圖示範如何從需求逐步篩選 Azure Compute Services。

### 講師講稿

不要直接從熟悉的技術或產品名稱開始選擇。先釐清是否需要完整作業系統控制、是否已有 Container、是否需要 Kubernetes，以及工作負載是否為事件驅動，再依流程圖評估合適的服務。

### 教學提醒

決策流程提供的是評估方向，不是唯一答案；Application Compatibility、營運能力、網路及成本需求仍需一起考量。

---

## Slide 13：Azure Storage 與 Database 服務

### 講解目標

區分 Azure Storage Services 與 Database Services。

### 講師講稿

Azure 提供不同類型的 Data Services。

首先需要區分 Storage 與 Database。

**Azure Storage**

主要用於儲存 Files、Objects、Messages 或 Disks。

例如：

- Blob Storage：圖片、文件及非結構化資料。
- Table Storage：簡單的 NoSQL key-value 資料。
- Azure Files：Shared File Storage。
- Queue Storage：簡單的 Message Queuing。
- Managed Disks：Azure VM 使用的 Block Storage。

**Azure Database Services**

主要提供資料查詢、交易處理及資料管理能力。

例如：

- Azure SQL Database
- Azure SQL Managed Instance
- Azure Cosmos DB
- Azure Database for PostgreSQL

### 實務案例

一個電子商務應用程式可能使用：

- Azure SQL Database 儲存 Orders 與 Customers。
- Azure Blob Storage 儲存 Product Images。
- Azure Queue Storage 處理非同步工作。

### 教學提醒

Azure SQL Database 並不是將 SQL Server 安裝在 Azure VM 上。

它是 Managed Database Service。

Day 2 將進一步比較 Azure SQL Database、Managed Instance 與 SQL Server on Azure VMs。

---

## Slide 14：資料服務選擇與佇列服務

### 講解目標

依資料型態、交易需求、相容性與管理責任選擇資料服務，並比較 Azure Queue Storage 與 Service Bus 的使用情境。

### 講師講稿

選擇資料服務時，先確認資料是關聯式或 NoSQL、是否需要交易、預期擴展方式及既有系統相容性。Queue Storage 適合較簡單、可平行處理且不要求嚴格順序的工作；Service Bus 則適合需要訊息順序、重複偵測、交易或 Dead-letter Queue 等進階訊息能力的情境。

### 教學提醒

兩種佇列服務並非只以「快慢」區分，應以訊息語意、可靠性需求及工作流程複雜度選擇。

---

## Slide 15：Azure Networking 基礎

### 講解目標

建立 Azure Networking 的基本觀念。

### 講師講稿

Azure Networking 的核心服務之一是 Azure Virtual Network，簡稱 VNet。

VNet 提供 Azure 中的邏輯隔離網路環境。

我們可以在 VNet 中建立 Subnets，並透過 Routing 與 Security Controls 管理流量。

**Network Security Group（NSG）**

用來控制網路流量的 Allow 與 Deny Rules。

**Private Endpoint**

透過 Azure Private Link，讓支援的 Azure Services 可以透過 Private IP Address 存取。

**Azure Load Balancer**

提供 Layer 4 Load Balancing。

**Application Gateway**

提供 Layer 7 Application Delivery，並可搭配 Web Application Firewall 功能。

### 實務案例

ASP.NET Core Application 部署至 Azure App Service。

Database 使用 Azure SQL Database。

最初的 Lab 可以使用受限制的 Public Connectivity。

在 Production Architecture 中，則可能進一步評估：

- Private Endpoint
- VNet Integration
- Network Access Restrictions

### 教學提醒

需要強調：

App Service VNet Integration 與 Private Endpoint 不是相同功能。

- VNet Integration 主要處理 App Service 的 Outbound Connectivity。
- Private Endpoint 可提供支援服務的 Private Inbound Connectivity。

---

## Slide 16：Azure Private Network Traffic Flow

### 講解目標

配合網路流量圖，說明 Public Connectivity 與 Private Connectivity 的路徑差異。

### 講師講稿

請學員沿著圖中的流量方向，辨認應用程式、VNet、Private Endpoint 與目標 Azure Service 的關係。Private Endpoint 透過 Private Link 提供服務的私有連線端點；實際可達性仍須搭配正確的 DNS、網路路由及存取設定。

### 教學提醒

Private Endpoint 不會自動替應用程式完成所有網路設定；Network Security 與 Identity Security 也需分別設計。

---

## Slide 17：Microsoft Entra ID 與 Azure RBAC

### 講解目標

理解 Authentication 與 Authorization 的差異。

### 講師講稿

Microsoft Entra ID 是 Microsoft 的 Cloud Identity and Access Management Service。

它可以管理：

- Users
- Groups
- Applications
- Service Principals

在 Azure 中，Identity 與 Authorization 是兩個不同的概念。

**Authentication**

回答：

「你是誰？」

**Authorization**

回答：

「你可以做什麼？」

例如，使用者成功登入 Azure Portal，代表已完成 Authentication。

但這不表示使用者可以建立或刪除所有 Azure Resources。

是否具有這些權限，取決於 Azure RBAC。

### Azure RBAC

Azure RBAC 的主要組成包括：

- Security Principal
- Role Definition
- Scope

例如：

某位 Developer 在特定 Resource Group 具有 Contributor Role。

代表該 Developer 可以管理該 Scope 內許多 Azure Resources，但不能因此自動取得所有角色指派管理權限。

### 教學提醒

Day 3 會進一步區分：

1. User Authentication
2. Managed Identity
3. GitHub OIDC Workload Identity Federation

---

# Module 3：Azure 應用程式託管選項

**時間：40 分鐘**  
**投影片：Slides 18–24**

## Slide 18：Azure 應用程式託管模型

### 講解目標

理解不同 Application Hosting Models 的差異。

### 講師講稿

Application Hosting Model 會影響開發、部署及維運方式。

傳統應用程式通常部署在 Virtual Machines。

這種方式具有較高的 Infrastructure Control，但也需要管理：

- Operating System
- Runtime
- Patching
- Monitoring
- Scaling

PaaS Hosting 則將部分 Infrastructure Management 交給 Cloud Provider。

Container Hosting 將 Application 與 Dependencies 封裝成 Container Images。

Kubernetes Hosting 進一步提供 Container Orchestration。

Serverless Hosting 則讓開發者更專注於 Application Logic。

### 實務案例

如果一個 ASP.NET Core Application 不需要特殊 OS Configuration，通常可以優先評估 Azure App Service。

如果應用程式已經 Containerized，則可以評估 Container Apps 或 AKS。

### 教學提醒

Hosting Model 的選擇不是單純的技術升級。

需要考量：

- Application Compatibility
- Team Skills
- Operational Requirements
- Security
- Cost

---

## Slide 19：Azure App Service 基礎

### 講解目標

理解 Azure App Service 的主要功能與使用情境。

### 講師講稿

Azure App Service 是 Azure 提供的 Managed Web Application Hosting Platform。

它支援多種 Application Runtimes，包括：

- .NET
- Java
- Node.js
- Python

Azure App Service 可協助管理底層 Hosting Infrastructure。

開發者主要專注於：

- Application Code
- Configuration
- Deployment
- Monitoring

App Service 也提供與 GitHub Actions 等 CI/CD Platforms 整合的能力。

### 實務案例

假設企業目前透過 IIS 部署 ASP.NET Core Application。

若應用程式沒有特殊的 OS Dependencies，可以評估將它部署至 Azure App Service。

這通常不需要將整個 Application 重新開發。

### 教學提醒

App Service 是 Managed Platform，但仍需要妥善管理：

- Application Security
- Runtime Compatibility
- Application Settings
- Network Access
- Identity and Permissions

---

## Slide 20：Azure App Service 架構：Plan、Web App 與 Scaling

### 講解目標

理解 App Service Plan 與 Web App 的關係。

### 講師講稿

在 Azure App Service 中，需要區分兩個重要 Resources。

**App Service Plan**

定義 Hosting Resources，例如：

- Pricing Tier
- Compute Capacity
- Instance Size
- Scaling Capabilities

**Web App**

代表實際部署的 Web Application。

一個 App Service Plan 可以承載多個 Web Apps。

因此，多個 Web Apps 可能共用同一組 Compute Resources。

### Scaling

**Scale Up**

增加單一 Instance 的 Compute Capacity。

**Scale Out**

增加 Application Instances 的數量。

### Deployment Slots

Deployment Slots 可協助建立 Staging Environment，並支援部署驗證與切換。

但並非所有 Pricing Tiers 都支援 Deployment Slots。

### 教學提醒

建立 Web App 時，不只是建立一個 Application Resource。

還需要理解它背後使用的 App Service Plan。

App Service Plan 的選擇會直接影響成本與效能。

---

## Slide 21：App Service Scale Up 與 Scale Out

### 講解目標

利用圖示比較增加單一執行個體規格與增加執行個體數量的差異。

### 講師講稿

Scale Up 是提高單一 Instance 的運算規格；Scale Out 則是增加 Instance 數量。兩種方式都會影響成本及應用程式容量，選擇時要依據負載特性與服務限制評估。

### 教學提醒

Scale Out 時應考慮 Stateless Design、Session State 與後端資料庫容量；增加 Instance 數量本身不等於高可用性。

---

## Slide 22：Azure Container Apps、AKS 與 Azure Functions

### 講解目標

比較 Container-based 與 Serverless Hosting Options。

### 講師講稿

除了 App Service，Azure 還提供其他現代化 Hosting Services。

**Azure Container Apps**

適合已經 Containerized 的 Applications。

可以用於：

- REST APIs
- Microservices
- Background Workers
- Event-driven Workloads

**Azure Kubernetes Service（AKS）**

適合需要 Kubernetes Platform Capabilities 的應用程式。

例如：

- Kubernetes-native Deployment
- Advanced Container Orchestration
- Complex Microservices Architecture

**Azure Functions**

適合 Event-driven Processing。

例如：

- HTTP-triggered Functions
- Scheduled Jobs
- Queue-triggered Processing

### 實務案例

企業可以使用：

- App Service 執行主要 Web Application。
- Container Apps 執行 Background Workers。
- Azure Functions 處理 Scheduled Tasks。

### 教學提醒

Containerization 不代表一定需要 Kubernetes。

對於不需要直接管理 Kubernetes 的應用程式，Container Apps 可能是更簡單的選項。

---

## Slide 23：Container Compute 服務比較

### 講解目標

使用比較圖整理 Azure Container Apps、AKS 與 Azure Functions 的部署模型、營運複雜度、擴展及控制能力。

### 講師講稿

請學員依工作負載與平台需求比較這些服務：Container Apps 提供受管理的 Container Hosting；AKS 提供 Kubernetes Orchestration 與較高平台控制；Functions 適合事件驅動的程式執行。再帶回「需求先於服務」的選擇原則。

### 教學提醒

不要因為需要 Container 就直接選 AKS；若沒有 Kubernetes 特定需求，Container Apps 可能足以滿足需求且較簡化營運。

---

## Slide 24：如何選擇適合的 Azure 應用程式託管服務

### 講解目標

讓學員能依照 Application Requirements 選擇 Hosting Service。

### 講師講稿

選擇 Hosting Platform 時，應先了解 Application Requirements。

例如：

- 是否需要完整 OS Control？
- 是否已經 Containerized？
- 是否需要 Kubernetes？
- 是否為 Event-driven Workload？
- 是否需要特定 Networking Features？
- 團隊是否具備相關維運能力？

### 建議評估流程

1. 確認 Application Runtime。
2. 分析 Dependencies。
3. 評估 Infrastructure Control Requirements。
4. 評估 Scalability。
5. 評估 Security Requirements。
6. 比較 Operational Complexity 與 Cost。

### 課程情境

本課程選擇 Azure App Service，原因是：

- Sample Application 使用 ASP.NET Core。
- 不需要特殊 OS-level Configuration。
- 希望降低 Infrastructure Management。
- 後續需要整合 Azure SQL Database。
- Day 3 會導入 Managed Identity 與 GitHub Actions。

### 教學提醒

不要只根據功能數量選擇服務。

適合的架構通常是在 Requirements、Complexity 與 Cost 之間取得平衡。

---

# Module 4：應用程式現代化策略

**時間：30 分鐘**  
**投影片：Slides 25–29**

## Slide 25：應用程式現代化（Application Modernization）簡介

### 講解目標

理解 Application Modernization 的目的與主要驅動因素。

### 講師講稿

Application Modernization 不只是將應用程式搬到 Cloud。

真正的目標是改善 Application 的：

- Architecture
- Deployment
- Security
- Scalability
- Reliability
- Operations

例如，一個應用程式即使已經部署到 Azure VM，仍可能保留：

- Manual Deployment
- Hard-coded Credentials
- Limited Monitoring
- Single-instance Architecture

這代表它完成了 Cloud Migration，但不一定完成 Application Modernization。

### 實務案例

本課程使用三天逐步完成現代化：

**Day 1**

將 ASP.NET Core Application 部署至 Azure App Service。

**Day 2**

將 SQL Server Database 移轉至 Azure SQL Database。

**Day 3**

導入：

- Microsoft Entra ID
- Managed Identity
- Azure Key Vault
- GitHub Actions
- Application Insights

### 教學提醒

Cloud Migration 與 Application Modernization 有關，但不是相同概念。

---

## Slide 26：應用程式現代化的 6Rs 策略

### 講解目標

理解不同 Application Modernization Strategies。

### 講師講稿

企業在規劃 Application Modernization 時，可以使用 Rs Framework 協助分類策略。

本課程使用六種策略作為教學模型。

**Rehost**

將應用程式搬到新的 Hosting Environment，盡量不修改程式碼。

例如：

On-premises VM → Azure VM。

**Replatform**

改變 Hosting Platform，但不大幅修改 Application Architecture。

例如：

IIS-hosted ASP.NET Core → Azure App Service。

**Refactor**

改善 Application Code 或內部設計。

例如：

改善 Data Access Layer 或移除不必要的 Dependencies。

**Rearchitect**

重新設計 Application Architecture。

例如：

將部分 Monolithic Components 拆分成獨立 Services。

**Rebuild**

重新開發應用程式。

**Replace**

使用新的 Software Product 或 SaaS 取代既有應用程式。

### 教學提醒

不同 Framework 對 Rs 的分類可能不同。

例如 Retire 與 Retain 也經常出現在 Cloud Migration Strategies 中。

應將 Rs 視為決策輔助工具，而不是唯一的正式分類。

---

## Slide 27：6Rs Modernization Strategies 圖示

### 講解目標

透過 6Rs 圖示回顧策略類型，強調策略選擇應依應用程式與業務情境而定。

### 講師講稿

請學員選擇圖中的一種策略，並說明它對 Application Code、Architecture 與 Operations 的影響。以本課程為例，將 ASP.NET Core 移至 App Service 是 Replatform；此舉不代表應用程式其他部分已全面現代化。

### 教學提醒

圖示用來輔助記憶；實際專案可能採用多種策略，且不同方法論的 Rs 分類不完全相同。

---

## Slide 28：如何選擇適合的應用程式現代化策略

### 講解目標

學習如何根據 Application Assessment 選擇 Modernization Strategy。

### 講師講稿

不是所有應用程式都適合直接 Rebuild。

重新開發可能需要大量時間、預算與測試。

因此，Modernization Strategy 應該從 Assessment 開始。

### 評估項目

**Business Requirements**

應用程式是否仍符合業務需求？

**Technical Dependencies**

是否依賴特定 OS、Middleware 或第三方元件？

**Database Compatibility**

資料庫是否可以移轉到 Managed Database？

**Security**

是否使用過時的 Authentication 或 Credential Management？

**Operations**

是否依賴 Manual Deployment？

### 課程案例

目前系統：

- ASP.NET Core Web Application
- On-premises SQL Server
- Manual Deployment
- Traditional Connection Strings

建議逐步現代化：

1. Replatform Application。
2. Migrate Database。
3. Modernize Authentication。
4. Automate Deployment。
5. Improve Monitoring。

### 教學提醒

Modernization 通常是 Incremental Process。

不一定需要一次完成所有改造。

---

## Slide 29：Application Modernization Roadmap

### 講解目標

使用 Roadmap 圖串連本課程分階段進行的現代化工作。

### 講師講稿

以圖中的步驟回顧從 Application Hosting 開始，接續 Database Migration，再延伸至 Identity、安全設定、CI/CD 與 Monitoring 的漸進式路徑。說明每一步都可以獨立帶來改善，並依優先順序逐步完成。

### 教學提醒

Roadmap 是課程情境的示例，不是所有系統都必須依照完全相同的順序遷移。

---

# Module 5：Azure 架構設計基礎

**時間：25 分鐘**  
**投影片：Slides 30–32**

## Slide 30：Azure Well-Architected Framework 簡介

### 講解目標

理解 Azure Well-Architected Framework 的 Five Pillars。

### 講師講稿

Azure Well-Architected Framework 提供設計與改善 Cloud Workloads 的架構原則。

它包含五個 Pillars。

**Reliability**

確保應用程式可以在故障發生時維持服務或恢復運作。

**Security**

保護 Identity、Applications、Networks 與 Data。

**Cost Optimization**

確保雲端資源成本符合業務價值。

**Operational Excellence**

改善 Deployment、Monitoring、Maintenance 與 Operations。

**Performance Efficiency**

確保應用程式能有效利用 Resources，並因應負載變化。

### 實務案例

對本課程的 ASP.NET Core Application：

- Reliability：考量 App Service Availability。
- Security：使用 Managed Identity。
- Cost Optimization：選擇適當的 Pricing Tier。
- Operational Excellence：使用 GitHub Actions。
- Performance Efficiency：評估 Scaling。

### 教學提醒

Five Pillars 之間可能存在 Trade-offs。

例如提高 Redundancy 可能增加成本。

架構設計需要根據 Business Requirements 做出選擇。

---

## Slide 31：高可用性（Availability）與擴展性（Scalability）設計

### 講解目標

理解 Availability、Reliability 與 Scalability 的差異。

### 講師講稿

Availability 與 Scalability 是不同概念。

**Availability**

主要關注系統是否能持續提供服務。

**Scalability**

主要關注系統是否能因應 Workload Growth。

### Vertical Scaling

增加單一 Instance 的 Compute Resources。

例如：

從較小的 App Service Plan Instance 升級到較大的 Instance。

### Horizontal Scaling

增加 Application Instances。

例如：

從一個 App Service Instance 增加到多個 Instances。

### Stateless Application

在 Horizontal Scaling Architecture 中，應盡量避免將重要 Session State 只儲存在單一 Application Instance。

否則不同 Requests 被導向不同 Instances 時，可能發生 Session Consistency 問題。

### 教學提醒

Scaling 不等於 High Availability。

即使增加 Instances，仍需要考慮：

- Failure Domains
- Database Availability
- Networking
- Monitoring
- Recovery Strategy

---

## Slide 32：Azure 安全性與成本最佳化考量

### 講解目標

理解 Azure Security 與 Cost Optimization 的基本原則。

### 講師講稿

Cloud Architecture 必須同時考量 Security 與 Cost。

### Security

應優先考慮：

- Least Privilege
- Identity-based Authentication
- Network Access Control
- Encryption
- Monitoring
- Secure Configuration

在 Day 3，我們會使用 Managed Identity 減少 Application Credentials 的管理需求。

### Cost Optimization

Azure Resources 的成本可能受到以下因素影響：

- Pricing Tier
- Instance Size
- Instance Count
- Storage Usage
- Network Traffic
- Service Consumption

### 實務案例

建立 App Service 時，應選擇符合 Lab 需求的 Pricing Tier。

不需要為了簡單的 Demo Application，直接使用高規格 Production Tier。

### 教學提醒

Cloud Resources 可能在沒有使用者流量時仍持續產生成本。

因此需要：

- Cost Monitoring
- Budgets
- Resource Cleanup

---

# Module 6：Infrastructure as Code 簡介

**時間：15 分鐘**  
**投影片：Slides 33–35**

## Slide 33：Infrastructure as Code（IaC）基礎概念

### 講解目標

理解 IaC 的目的，以及 Declarative 與 Imperative 的差異。

### 講師講稿

傳統 Infrastructure Provisioning 經常依賴手動操作。

例如：

1. 登入 Azure Portal。
2. 建立 Resource Group。
3. 建立 App Service Plan。
4. 建立 Web App。
5. 設定 Application Settings。

如果需要建立 Development、Test 與 Production Environments，就可能需要重複執行相同操作。

這容易造成 Configuration Drift。

Infrastructure as Code 可以使用程式碼定義 Infrastructure。

主要優點包括：

- Repeatability
- Consistency
- Version Control
- Automation
- Reviewability

### Declarative vs. Imperative

**Declarative**

描述期望的 Infrastructure State。

**Imperative**

描述達成結果所需執行的操作步驟。

### 教學提醒

IaC 不代表所有 Infrastructure 都必須完全自動化。

企業可以逐步導入 IaC。

本課程 Day 1 先介紹概念，Day 3 再展示 GitHub Actions Integration。

---

## Slide 34：Azure Bicep 簡介

### 講解目標

理解 Bicep 的用途及基本 Deployment Workflow。

### 講師講稿

Azure Bicep 是 Azure 原生的 Infrastructure as Code Language。

Bicep 使用 Declarative Syntax 定義 Azure Resources。

例如：

我們可以在 Bicep File 中定義：

- Resource Name
- Resource Type
- Location
- SKU
- Resource Properties

Bicep 會透過 Azure Resource Manager 進行 Deployment。

### 主要組成

**Parameters**

讓 Template 可以接收不同環境的設定值。

**Resources**

定義要建立或管理的 Azure Resources。

**Modules**

協助重複使用 Infrastructure Definitions。

**Outputs**

提供 Deployment 完成後需要使用的資訊。

### Deployment Workflow

1. 撰寫 Bicep File。
2. 驗證 Template。
3. 使用 Azure CLI 或其他 Deployment Tools。
4. Azure Resource Manager 處理 Deployment。
5. 建立或更新 Azure Resources。

### 教學提醒

Bicep 主要管理 Azure Infrastructure。

它不會自動取代所有 Application Deployment Steps。

Day 3 將展示 GitHub Actions 如何整合：

- Infrastructure Deployment
- Application Build
- Application Deployment

本頁只需要簡短示範，不安排獨立 Lab。

---

## Slide 35：Bicep Deployment Flow

### 講解目標

利用部署流程圖說明 Bicep、ARM 與 Azure Resources 之間的關係。

### 講師講稿

請學員沿著流程圖理解：Bicep 描述期望的 Infrastructure，部署工具將定義提交給 ARM，由 ARM 驗證並部署或更新 Azure Resources。Bicep 是宣告資源狀態的語言，不是獨立的部署平台。

### 教學提醒

本頁聚焦 Infrastructure Deployment；Application Build 與 Application Deployment 是相關但不同的流程，Day 3 再說明如何由 GitHub Actions 串接。

---

# Module 7：Hands-on Lab 1

**時間：35 分鐘**  
**投影片：Slides 36–40**

## Slide 36：Lab 1：實作情境、架構與學習目標

### 講解目標

說明 Lab 的目的、環境及預期成果。

### 講師講稿

接下來我們要將前面介紹的 Azure Fundamentals 應用到實際部署。

本次 Lab 使用 ASP.NET Core Web Application。

我們會將它部署至 Azure App Service。

今天的目標不是重新開發 Application，而是熟悉 Azure Application Hosting。

### Lab Architecture

Application：

- ASP.NET Core

Hosting：

- Azure App Service

Infrastructure：

- Resource Group
- App Service Plan
- Web App

### 預期成果

完成 Lab 後，學員應該可以：

1. 找到自己的 Azure Subscription。
2. 建立 Resource Group。
3. 建立 App Service。
4. 部署 Application。
5. 透過 HTTPS 存取 Application。

### 教學提醒

本 Lab 不需要完成 Database Migration。

Database Integration 將安排在 Day 2。

建議 Instructor 事先準備：

- Sample Application
- Deployment Package
- Azure Subscription Permissions
- Lab Naming Convention

---

## Slide 37：探索 Azure Portal 與 Resource Group

### 講解目標

帶領學員熟悉 Azure Portal 並建立 Resource Group。

### 講師講稿

Azure Portal 是 Azure 的 Web-based Management Interface。

我們可以透過 Portal 建立、設定及監控 Azure Resources。

首先確認目前登入的 Account 與 Subscription。

如果使用者具有多個 Subscriptions，需要特別注意選擇正確的 Subscription。

### 操作步驟

1. 開啟 Azure Portal。
2. 搜尋 Resource Groups。
3. 選擇 Create。
4. 選擇 Subscription。
5. 輸入 Resource Group Name。
6. 選擇 Region。
7. 選擇 Review + Create。

### 建議命名

`rg-appmodernization-dev`

### 驗證重點

確認：

- Resource Group 已建立。
- Subscription 正確。
- Resource Group Name 正確。

### 教學提醒

Resource Group 的 Region 主要決定 Resource Group Metadata 的儲存位置。

不代表其中所有 Resources 都必須部署在同一個 Region。

---

## Slide 38：建立 Azure App Service

### 講解目標

建立 App Service Plan 與 Web App。

### 講師講稿

接下來建立 Azure App Service。

建立 Web App 時，Azure 會要求我們設定多個項目。

### Resource Group

選擇剛剛建立的 Resource Group。

### Web App Name

Web App Name 必須符合 Azure Naming Requirements。

使用預設 Azure Domain 時，名稱通常需要符合對應的唯一性要求。

### Publish

選擇 Code。

因為本次直接部署 ASP.NET Core Application，而不是 Container Image。

### Runtime Stack

選擇與 Sample Application 相容的 .NET Runtime。

### Operating System

依照 Sample Application 的需求選擇 Windows 或 Linux。

### App Service Plan

選擇符合 Lab 需求的 Pricing Tier。

### 教學提醒

在建立 Resource 前，應檢查：

- Subscription
- Region
- Runtime
- Operating System
- Pricing Tier
- Estimated Cost

---

## Slide 39：部署 ASP.NET Core 應用程式

### 講解目標

將 ASP.NET Core Application 部署至 Azure App Service。

### 講師講稿

完成 App Service 建立後，接下來需要部署 Application Code。

首先確認 Sample Application 可以在 Local Environment 成功 Build。

### Build

執行：

```bash
dotnet restore
dotnet build
```

`dotnet restore` 用於還原 Project Dependencies。

`dotnet build` 用於編譯 Application。

### Publish

執行：

```bash
dotnet publish -c Release -o ./publish
```

這會將 Application Publish Output 放到指定目錄。

### Deployment

本課程使用 Instructor-provided Deployment Method。

可以使用預先準備的 ZIP Deployment Package 或 Deployment Script。

部署時應確認：

- Target Web App
- Deployment Package
- Runtime Compatibility

### 驗證

部署完成後：

1. 開啟 App Service URL。
2. 確認 Application 首頁。
3. 測試基本功能。

### 教學提醒

不要將 Development Secrets 或 Production Credentials 直接包含在 Deployment Package 中。

本次 Lab 先專注於 Application Hosting。

Day 3 會進一步介紹 Secure Configuration 與 Managed Identity。

---

## Slide 40：驗證部署結果與 Troubleshooting

### 講解目標

學習驗證 App Service Deployment 並排除基本問題。

### 講師講稿

Application Deployment 完成後，不代表整個部署流程已經成功。

我們還需要進行 Validation。

### Validation Checklist

確認：

1. Web App Status 為 Running。
2. Application URL 可以存取。
3. HTTPS 正常。
4. Application 可以正常啟動。
5. 基本功能可以正常操作。

### 常見問題

**Runtime Version Mismatch**

Application Target Framework 與 Hosting Runtime 不相容。

**Application Startup Failure**

Application 啟動時發生 Exception。

**Missing Configuration**

Application 缺少必要的 Settings。

**Deployment Package Error**

Deployment Package 結構或內容不正確。

### Troubleshooting Tools

可以使用：

- App Service Log Stream
- Application Logs
- Deployment Logs
- Azure Portal Diagnostics

### 教學提醒

遇到問題時，應先確認：

- Application 是否成功 Build。
- Deployment 是否成功。
- Application 是否成功啟動。
- Logs 是否提供錯誤資訊。

不要只根據 HTTP Status Code 猜測問題原因。

---

# Module 8：課程回顧與 Q&A

**時間：15 分鐘**  
**投影片：Slide 41**

## Slide 41：Day 1 課程總結與重點回顧

### 講解目標

整合 Day 1 的重要概念，並銜接 Day 2 的 Database Migration。

### 講師講稿

今天我們從 Azure Fundamentals 開始，逐步了解 Azure Application Hosting 與 Application Modernization。

首先介紹：

- Cloud Computing
- IaaS、PaaS、SaaS
- Azure Regions
- Subscriptions
- Resource Groups

接著認識 Azure Core Services，包括：

- Compute
- Storage
- Database
- Networking
- Identity

在 Application Hosting 部分，我們比較：

- Azure Virtual Machines
- Azure App Service
- Azure Container Apps
- AKS
- Azure Functions

並且說明為什麼本課程選擇 Azure App Service。

### Application Modernization

我們介紹了不同的 Modernization Strategies。

需要記住：

Application Modernization 不一定代表重新開發應用程式。

可以透過 Incremental Modernization 逐步改善既有系統。

### Infrastructure as Code

我們也介紹了：

- IaC Concepts
- Azure Bicep
- Declarative Infrastructure

### Hands-on Achievement

今天最重要的實作成果是：

成功將 ASP.NET Core Application 部署至 Azure App Service。

### Day 2 Preview

明天將繼續使用同一個 Application。

主要工作包括：

1. 評估 SQL Server Database。
2. 認識 Azure SQL Deployment Options。
3. 介紹 Azure Database Migration Service。
4. 執行 Database Migration。
5. 將 ASP.NET Core Application 連接至 Azure SQL Database。

### 建議 Q&A

可以向學員提出以下問題：

1. Azure App Service 與 Azure Virtual Machines 的主要差異是什麼？
2. App Service Plan 與 Web App 有什麼不同？
3. Rehost 與 Replatform 的差異是什麼？
4. 為什麼企業需要 Infrastructure as Code？
5. 為什麼 Application Modernization 不只是 Cloud Migration？

### 課程結語

Day 1 的重點是建立 Azure Fundamentals，並完成第一階段 Application Replatforming。

Day 2 將把 Modernization 延伸到 Database Layer。

---

# Day 1 Speaker Notes 使用建議

## 教學時間配置

| Module | Slides | Duration |
|---|---|---:|
| Microsoft Azure 簡介 | 1–10 | 40 分鐘 |
| Azure 核心服務 | 11–17 | 40 分鐘 |
| Azure 應用程式託管選項 | 18–24 | 40 分鐘 |
| 應用程式現代化策略 | 25–29 | 30 分鐘 |
| Azure 架構設計基礎 | 30–32 | 25 分鐘 |
| Infrastructure as Code 簡介 | 33–35 | 15 分鐘 |
| Hands-on Lab 1 | 36–40 | 35 分鐘 |
| 課程回顧與 Q&A | 41 | 15 分鐘 |
| **Total** | **41 Slides** | **240 分鐘** |

## 講師準備事項

### Azure Environment

- 確認 Azure Subscription 可正常使用。
- 確認學員具有建立 Resource Group 與 App Service 的權限。
- 確認所選 Region 支援 Lab 所需服務。
- 確認 App Service Pricing Tier 與成本。

### Sample Application

- 準備 ASP.NET Core Sample Application。
- 確認 Application 可成功 Build。
- 準備 Deployment Package。
- 確認 Application 可成功部署至 Azure App Service。

### Lab Preparation

- 預先測試完整 Lab Workflow。
- 準備 Deployment Troubleshooting Notes。
- 準備備用 Deployment Package。
- 確認所有 Lab Resources 可以在課程時間內建立。

### 教學原則

- Day 1 以 Azure Fundamentals 為主要重點。
- 避免過度深入 AKS、Networking 與 Security。
- 優先建立 Azure Resource Management 的基本觀念。
- 使用 ASP.NET Core Application 串連各項 Azure Services。
- 將複雜的 Identity 與 CI/CD Implementation 留到 Day 3。