# App Modernization for Azure
# Day 1：Azure 基礎與應用程式現代化
## Speaker Notes

**課程時間：** 4 小時（240 分鐘）
**投影片數量：** 40 張
**目標對象：** Developers、IT Professionals、DevOps Engineers、Solution Architects
**課程程度：** Beginner to Intermediate

---

# Module 1：Microsoft Azure 簡介

**時間：** 40 分鐘
**投影片：** Slides 1–10

## Slide 1：什麼是 Microsoft Azure？

### 講解目標

建立 Azure 與雲端運算的基本概念，並說明企業採用雲端的價值。

### 講師講稿

Azure 是 Microsoft 提供的 Cloud Computing Platform，可在需要時取得運算、儲存、網路、資料庫及受管理服務。

投影片中的主要特色包括：

- **On-demand Resources**：依需求配置資源。
- **Elasticity**：依工作負載調整容量。
- **Global Infrastructure**：在全球區域部署應用程式。
- **Managed Services**：減少平台維運工作。
- **Pay-as-you-go**：依實際使用或所選計價模式付費。

可用典型情境串起：Web Application、REST API、資料庫託管、Application Modernization、備份與災難復原，以及 AI／Data Analytics。

強調雲端的核心價值是 Agility、Scalability、Reliability 與 Operational Efficiency，而不是在所有情境下都必然比 On-premises 便宜。

### 教學提醒

可以請學員說出目前組織中的伺服器、資料庫或部署流程哪些仍需人工維護，再引出後續的責任分工與 PaaS 概念。

---

## Slide 2：On-premises 與 Azure 圖示

### 講解目標

透過架構圖比較自行管理資料中心與使用 Azure 的差異。

### 講師講稿

請學員觀察圖中的資源位置與管理範圍。On-premises 環境需要組織自行採購、配置及維護伺服器、儲存及網路；Azure 則提供可依需求取得的雲端資源。

雲端不代表管理責任完全消失，而是可以依服務模型把部分基礎架構或平台維運交給供應商。

### 教學提醒

不要把此圖解讀成所有工作都由 Azure 負責。接著應以 IaaS、PaaS、SaaS 說明責任如何隨服務模型變化。

---

## Slide 3：雲端運算與服務模型：IaaS、PaaS、SaaS

### 講解目標

理解 IaaS、PaaS、SaaS 的差異，以及 Cloud Service Model 如何影響管理責任。

### 講師講稿

- **IaaS：** Azure 提供 VM、Storage 與 Networking；使用者管理作業系統、Runtime、Middleware、Application 與 Data。Azure VM 是典型範例。
- **PaaS：** Azure 管理更多底層平台；使用者主要管理 Application、Configuration、Data 與 Access Control。Azure App Service 是典型範例。
- **SaaS：** 使用者直接使用完整軟體服務，例如 Microsoft 365。

以 ASP.NET Core 為例：

- VM 需要自行處理 IIS、作業系統更新及應用程式部署。
- App Service 主要處理程式碼、設定與資料存取。
- SaaS 不需要自行部署應用程式或管理底層平台。

投影片的 App Modernization 方針是：除了將應用程式移上雲端，也評估能否從 IaaS 轉向 PaaS，以降低維運負擔。

### 教學提醒

可請學員對照 Azure VM、App Service、Microsoft 365，說明哪些責任屬於自己、哪些屬於 Azure。

---

## Slide 4：Shared Responsibility Model 圖示

### 講解目標

以責任分工圖加強 IaaS、PaaS、SaaS 的概念。

### 講師講稿

從圖中比較不同服務模型下，Customer 與 Cloud Provider 的責任範圍。越接近 SaaS，供應商管理的層級越多。

即使在 PaaS 或 SaaS，Customer 仍需管理 Identity、Permissions、Data Protection、Application Configuration 與正確使用方式。

### 教學提醒

提醒學員「Managed」不是「不用管理」，而是將低價值、重複性或平台層維運交給雲端服務。

---

## Slide 5：Azure 全球基礎架構：Regions 與 Availability Zones

### 講解目標

理解 Region、Availability Zone 與 Region Selection Considerations。

### 講師講稿

Azure Region 是 Azure 資料中心部署的地理區域。建立資源時需要選擇 Region；選擇時需考量：

- Data Residency
- Latency
- Service Availability
- Disaster Recovery
- Pricing

Availability Zone 是 Region 內具備獨立電力、冷卻及網路基礎設施的資料中心群組，用來降低單一資料中心故障的影響。

選擇 Region 時不只看距離，也要確認服務、Pricing Tier、法規需求及災難復原需求是否符合。

### 教學提醒

Availability Zone 不是所有服務都能直接使用；服務支援方式可能是 Zone-redundant、Zonal 或不支援，應以官方文件確認。

---

## Slide 6：Azure Availability Zone 圖示與 Region Pairing

### 講解目標

區分 Region、Availability Zone 與區域配對的角色。

### 講師講稿

講解時區分三個層次：

- **Region**：地理部署區域。
- **Availability Zone**：Region 內的獨立故障隔離單位。
- **Region Pair**：部分 Azure Regions 間的配對規劃，可支援災難復原策略。

Region Pairing 不會取代 Application Architecture；跨區備援仍需設計資料同步、DNS、流量切換與復原流程。

### 教學提醒

可引導學員回答：Availability Zone 解決的是區域內的機架或資料中心故障風險，跨區災難則需要更多架構設計。

---

## Slide 7：Azure 資源組織架構

### 講解目標

理解 Management Group、Subscription、Resource Group 與 Resource 的階層及用途。

### 講師講稿

Azure 資源採階層式管理：

- **Management Group**：跨 Subscription 套用治理規則。
- **Subscription**：管理資源、存取控制與計費邊界。
- **Resource Group**：相關資源的邏輯容器。
- **Resource**：實際部署的 Azure 服務執行個體。

例如 App Service Lab 可能包含 App Service Plan、Web App 與 Azure SQL Database。

### 教學提醒

強調 Resource Group 是管理與生命週期邏輯，不是安全邊界。刪除 Resource Group 會刪除其中的資源，但應先確認環境與資源之間的相依性。

---

## Slide 8：Azure Resource Manager（ARM）

### 講解目標

認識 ARM 作為 Azure Resource Deployment 與 Management Plane 的角色。

### 講師講稿

ARM 提供一致的 Resource Management API。Azure Portal、Azure CLI、Azure PowerShell、SDK、Bicep 與 Terraform 都透過 ARM 或其能力管理資源。

ARM 的常見價值：

- 結構化的資源階層與驗證。
- 一致的 Deployment 與管理介面。
- Access Control、Policy、Lock 與 Tags 等治理整合。
- 支援 IaC 自動化。

### 教學提醒

區分 ARM Template 與 Azure Resource Manager 名稱；前者是 JSON 標準範本格式，後者是資源部署與管理服務。

---

## Slide 9：Azure 資源管理與治理基礎

### 講解目標

認識 Azure Governance 的主要工具及其應用情境。

### 講師講稿

- **Azure RBAC**：控制誰可以對資源執行哪些管理動作。
- **Azure Policy**：評估或強制資源設定是否符合規則。
- **Resource Locks**：降低資源意外刪除或修改的風險。
- **Tags**：依部門、環境或專案分類資源。
- **Azure Cost Management**：分析與管理雲端支出。

治理案例：

- 以 Tags 區分 Development、Test、Production。
- Policy 限制可部署 Region。
- RBAC 套用 Least Privilege。
- Locks 保護關鍵資源。

### 教學提醒

RBAC、Policy、Lock 與 Tag 不能混為一談：RBAC 是操作權限，Policy 是設定合規，Lock 是避免變更，Tag 是資源分類與成本歸屬。

---

## Slide 10：Azure Governance 圖示

### 講解目標

提供治理工具如何組合使用的視覺脈絡。

### 講師講稿

可由 Resource Organization 起始，再使用 Tags、Policy、RBAC、Locks 與 Cost Management 建立治理架構。

治理要兼顧安全、合規、成本與營運效率；不應只在資源建立時設限，也應持續監控變更與成本。

### 教學提醒

可連結到 Azure Portal 中的 Subscriptions、Policy 與 Cost Management，但不要在此投影片進行長時間示範。

---

# Module 2：Azure 核心服務

**時間：** 40 分鐘
**投影片：** Slides 11–16

## Slide 11：Azure Compute 服務概觀

### 講解目標

比較 Azure VM、App Service、Container Apps、AKS 與 Functions 的定位。

### 講師講稿

- **Azure Virtual Machines**：傳統 VM-based Workloads，控制程度最高但維運責任較重。
- **Azure App Service**：託管 Web Application 與 API。
- **Azure Container Apps**：託管 Containerized Applications，適合 Microservices 與 Event-driven Scaling。
- **Azure Kubernetes Service**：提供 Managed Kubernetes 與較高的平台控制能力。
- **Azure Functions**：提供 Event-driven Serverless Compute。

選擇時考量 Infrastructure Control、Operational Complexity、Scalability、Application Architecture 與 Cost。

### 教學提醒

不要只選服務名聲或團隊熟悉度；應先確認 Runtime 相容性、部署方式、營運能力及預期負載。

---

## Slide 12：Compute Service Decision Flow 圖示

### 講解目標

使用決策流程縮小符合工作負載的 Compute 服務範圍。

### 講師講稿

先確認工作負載是否需要完整 OS Control、容器平台、Kubernetes Orchestration 或 Event-driven Execution，再決定服務類型。

Azure 架構決策不是一個單一答案；同一個系統可能會混合 App Service、Container Apps、Functions 與 Azure SQL。

### 教學提醒

可帶學員思考 Lab 的 ASP.NET Core Web App：是否需要完整 OS Control；若不需要，App Service 通常是較直接的 PaaS 選擇。

---

## Slide 13：Azure Storage 與 Database 服務

### 講解目標

區分 Azure 常見的 Storage 與 Managed Database 服務。

### 講師講稿

Azure Storage：

- Blob：Object／Binary Data。
- Table：NoSQL Key-value。
- Queue：非同步訊息佇列。
- Managed Disks：VM 的 Block Storage。
- Azure Files：Managed File Shares。

Azure Database：

- Azure SQL Database：Managed Relational Database。
- SQL Managed Instance：具較高 SQL Server 相容性的 PaaS 選項。
- Cosmos DB：Distributed NoSQL。
- Azure Database for PostgreSQL：Managed PostgreSQL。

選擇資料服務時評估 Relational vs. NoSQL、Transaction Requirements、Scalability、Compatibility 與 Management Responsibility。

Queue Storage 與 Service Bus 的差異：

- Queue Storage 適合簡單、低成本的工作佇列與平行處理。
- Service Bus 適合需要交易、訊息順序、重複偵測、Dead-letter Queue 或多服務工作流程。

### 教學提醒

Storage 與 Database 不只是「存資料」的選擇；資料格式、一致性、查詢方式、生命週期及成本都會影響選擇。

---

## Slide 14：Azure Networking 基礎

### 講解目標

理解 VNet、Subnet、NSG、Private Endpoint 與 Azure Load Balancing 的基本角色。

### 講師講稿

- **VNet**：Azure 中邏輯隔離的網路環境。
- **Subnet**：將 VNet劃分為網路區段。
- **NSG**：允許或拒絕網路流量。
- **Public IP**：提供公網連線。
- **Private Endpoint**：透過 Private Link 進入 Azure 服務的私有連線。
- **Azure Load Balancer**：Layer 4 負載分配。
- **Application Gateway**：Layer 7 應用程式流量管理。

Public Connectivity 使用 Public Endpoint；Private Connectivity 則透過 Private Network Path。

Network Security 管理網路連線，Identity Security 管理身分與權限；兩者是多層防護，不可互相取代。PaaS 服務也不一定需要直接部署在 VNet 中。

### 教學提醒

Lab 不需要把所有服務都放入 VNet，但應讓學員理解何時需要 Private Endpoint、NSG 或 Application Gateway。

---

## Slide 15：Azure Private Network Traffic Flow 圖示

### 講解目標

視覺化說明 Public 與 Private Network 連線方式。

### 講師講稿

依圖辨識流量來源、目標及是否經過 Public Endpoint 或 Private Network Path。當服務需要避免使用公開網路時，可評估 Private Endpoint、Private DNS 與所需網路連線設定。

### 教學提醒

需提醒學員 Private Endpoint 提供私有連線端點，不代表防火牆規則、DNS 與身分權限也同時正確設定。

---

## Slide 16：Microsoft Entra ID 與 Azure RBAC

### 講解目標

區分 Authentication、Authorization、Microsoft Entra ID 與 Azure RBAC。

### 講師講稿

Microsoft Entra ID 是 Cloud Identity and Access Management 服務，可管理 Users、Groups、Applications 與 Service Principals，並提供 SSO、Authentication 與 Conditional Access。

Azure RBAC 控制使用者或工作負載可以對 Azure Resource 執行哪些管理動作，由 Security Principal、Role Definition 與 Scope 組成。

常見角色：

- **Owner**：完整管理權限，包括角色指派。
- **Contributor**：可管理資源但不可管理所有角色指派。
- **Reader**：唯讀。
- **User Access Administrator**：管理角色指派。

Authentication 確認身分，Authorization 決定可執行的操作。

### 教學提醒

不要把所有權限配置給單一帳號。後續應以 Managed Identity 取代 Application 中儲存的資料庫或服務 Credentials。

---

# Module 3：Azure 應用程式託管選項

**時間：** 40 分鐘
**投影片：** Slides 17–23

## Slide 17：Azure 應用程式託管模型

### 講解目標

比較 VM、PaaS、Container、Kubernetes 與 Serverless Hosting Models。

### 講師講稿

應用程式可依架構及管理需求選擇：

1. VM-based Hosting
2. PaaS
3. Container-based Hosting
4. Kubernetes-based Hosting
5. Serverless Hosting

評估因素包括 Runtime 相容性、Infrastructure Management、Scaling、Deployment Complexity 與 Operational Cost。

現代化方向：

- 傳統 VM Hosting 可以評估轉向 PaaS。
- Monolithic Application 可依需求 Containerize。
- Event-driven Workload 可評估 Azure Functions。

### 教學提醒

不應要求所有應用都轉成微服務或容器；現代化應根據價值、風險與團隊能力選擇漸進方向。

---

## Slide 18：Azure App Service 基礎

### 講解目標

理解 Azure App Service 作為 Web Application、API 與 Web Backend 的 Managed PaaS 平台。

### 講師講稿

Azure App Service 支援 ASP.NET Core、Java、Node.js、Python 等 Runtime，並提供：

- Windows 與 Linux Hosting。
- CI/CD Deployment 整合。
- HTTPS 與 Custom Domains。
- Authentication 功能。
- Scaling 與 Deployment Slots，實際能力取決於 SKU。

適合：

- ASP.NET Core MVC 或 Web Frontend。
- REST APIs。
- Business Web Applications。
- 傳統 Web Application Modernization。

### 教學提醒

App Service 與 Azure Web App 指的是相同託管平台概念。提醒學員不同 SKU 決定功能、容量與成本，不應假設所有 Pricing Tier 都支援 Slot、Autoscale 或 Network Features。

---

## Slide 19：Azure App Service 架構：Plan、Web App 與 Scaling

### 講解目標

區分 App Service Plan、Web App、Scale Up、Scale Out 與 Deployment Slot。

### 講師講稿

- **App Service Plan**：定義運算資源、Instance Size、Pricing Tier 與 Scaling 能力；多個 Web Apps 可以共用。
- **Web App**：承載程式碼、Runtime Stack、Application Settings 與公開端點。
- **Scale Up**：提升單一實例規格。
- **Scale Out**：增加 Instance 數量。
- **Deployment Slots**：支援 Staging 與 Production 部署，可降低部署風險；需確認 SKU 支援。

### 教學提醒

共用 App Service Plan 時，資源會互相競爭運算容量，應依工作負載與隔離需求決定是否共用。

---

## Slide 20：App Service Scale Up 與 Scale Out 圖示

### 講解目標

以圖示區分垂直擴展與水平擴展。

### 講師講稿

Scale Up 是提高 VM/Instance規格；Scale Out 是增加執行個體數量。Autoscale 可依規則或負載調整容量，但需要應用程式能正確支援多個實例。

### 教學提醒

強調 Stateless 設計、Session State 外部化及資料庫瓶頸；Scale Out 不會自動解決所有效能問題。

---

## Slide 21：Azure Container Apps、AKS 與 Azure Functions

### 講解目標

比較三種適合現代雲端工作負載的服務。

### 講師講稿

- **Azure Container Apps**：Managed Container Hosting，適合 Microservices、APIs 與 Background Processing，支援 Event-driven Scaling。
- **AKS**：Managed Kubernetes，適合需要 Kubernetes Orchestration 或高平台控制能力的環境。
- **Azure Functions**：Event-driven Serverless，適合短時間任務、事件處理與自動化。

選擇考量：

- Deployment Model
- Operational Complexity
- Scaling Behavior
- Infrastructure Control

### 教學提醒

Container Apps 和 AKS 都可以執行容器，但營運模型與控制程度不同；Functions 偏向以事件觸發程式執行，不適合直接當成所有長時間應用程式的託管方式。

---

## Slide 22：Container Compute 服務比較圖示

### 講解目標

把 Container Apps、AKS 與 Functions 的定位與控制／維運程度視覺化。

### 講師講稿

依圖說明服務所提供的管理層與可控範圍。團隊不需要管理的愈多，可節省平台維運但控制彈性相對降低；反之 Kubernetes 提供較高控制，但需要較多 Kubernetes 專業與維運。

### 教學提醒

可請學員判斷本次 ASP.NET Core Lab 是直接改成 Container／AKS／Functions，還是先以 App Service 完成 Replatform。

---

## Slide 23：如何選擇適合的 Azure 應用程式託管服務

### 講解目標

將需求導向適合的 Azure Hosting 服務，並說明為什麼 Lab 選擇 App Service。

### 講師講稿

優先評估：

- 傳統 ASP.NET Core Web App：Azure App Service。
- Containerized API／Microservices：Azure Container Apps。
- Kubernetes Platform Requirements：AKS。
- Event-driven Processing：Azure Functions。
- 完整 OS Control：Azure Virtual Machines。

決策因素：

- Application Compatibility
- Operational Requirements
- Security Requirements
- Scalability
- Cost
- Team Skills

App Service 適合本課程的原因：

- 降低 Infrastructure Management。
- 簡化 ASP.NET Core Deployment。
- 易於整合 Azure SQL、Managed Identity 與 GitHub Actions。

### 教學提醒

要講清楚選擇不是永遠不變；日後若需要容器化、Kubernetes 或更細緻的 Scaling，再轉向更合適的平台。

---

# Module 4：應用程式現代化策略

**時間：** 30 分鐘
**投影片：** Slides 24–28

## Slide 24：應用程式現代化（Application Modernization）簡介

### 講解目標

理解現代化驅動因素、目標及漸進式現代化概念。

### 講師講稿

Application Modernization 是改善既有應用程式的 Architecture、Deployment 與 Operations。

常見驅動因素：

- Legacy Technology
- High Maintenance Cost
- Limited Scalability
- Security Requirements
- Slow Release Cycles
- Business Agility

現代化目標：

- Improve Reliability
- Increase Scalability
- Reduce Operational Overhead
- Improve Security
- Enable Continuous Delivery

現代化不一定代表重新開發整個系統；可依風險與價值採漸進式改善。

### 教學提醒

區分 Migration 與 Modernization：Migration 是將工作負載移至新環境，Modernization 更進一步改善架構、營運或交付方式。

---

## Slide 25：應用程式現代化的 6Rs 策略

### 講解目標

認識 Rehost、Replatform、Refactor、Rearchitect、Rebuild 與 Replace。

### 講師講稿

- **Rehost**：移至新的 Hosting Environment，盡量不修改程式。
- **Replatform**：調整底層平台以減少維運負擔。
- **Refactor**：改善程式碼或內部設計。
- **Rearchitect**：重新設計應用程式架構。
- **Rebuild**：重新開發應用程式。
- **Replace**：使用其他產品或 SaaS取代。

不同 Cloud Adoption Framework 或 Migration Methodology 對 Rs 分類可能不同，例如 Retain 或 Retire，因此應以組織的方法論為準。

### 教學提醒

不要以為改變越大一定越好。應依業務價值、技術債、相依性、風險與成本選擇。

---

## Slide 26：6Rs Modernization Strategies 圖示

### 講解目標

以圖像總覽各策略的變革程度與複雜度。

### 講師講稿

依圖說明 6Rs 是評估選項，不是互相排斥的單一決策。大型應用可以同時對不同元件採取不同策略，例如資料庫 Replatform、前端 Refactor、報表功能 Replace。

### 教學提醒

可請學員觀察不同策略可能需要的時間、風險與現代化程度，但不要將圖中的位置視為固定數值。

---

## Slide 27：如何選擇適合的應用程式現代化策略

### 講解目標

使用評估面向決定現代化策略及課程 Lab 的現代化路徑。

### 講師講稿

評估面向：

1. Business Requirements
2. Application Architecture
3. Technical Debt
4. Database Dependencies
5. Security Requirements
6. Migration Cost and Risk

範例情境是部署在 On-premises Windows Server 的 ASP.NET Core 應用程式：

- 使用 SQL Server。
- 採手動部署。
- 傳統 Connection String 管理資料庫帳密。

建議路徑：

1. Web Application 部署至 App Service。
2. SQL Server 移轉至 Azure SQL Database。
3. 導入 Managed Identity。
4. 使用 GitHub Actions 自動化部署。

Lab 的分類：

- App Service：Replatform。
- Azure SQL Database：Database Replatform。
- Managed Identity：Security Modernization。
- GitHub Actions：Deployment Modernization。

### 教學提醒

不要把「移到 Azure」就視為完整現代化；應說明本課程每一天所改善的層次。

---

## Slide 28：Application Modernization Roadmap 圖示

### 講解目標

串聯評估、移轉、現代化、資料及持續交付的順序。

### 講師講稿

Roadmap 通常不是一次性重寫，而是從 Assessment 開始，再依優先順序進行移轉、平台化、架構改善及營運改善。

可以與課程銜接：

- Day 1：Azure 基礎、Hosting 與 App Service。
- Day 2：資料庫評估與 Azure SQL Migration。
- Day 3：Managed Identity、CI/CD 與監控。

### 教學提醒

提醒學員 Roadmap 應以業務風險與價值排序，並保留回復、驗證及持續優化步驟。

---

# Module 5：Azure 架構設計基礎

**時間：** 25 分鐘
**投影片：** Slides 29–31

## Slide 29：Azure Well-Architected Framework 簡介

### 講解目標

認識 Azure Well-Architected Framework 的五個 Pillars。

### 講師講稿

Azure Well-Architected Framework 提供設計及改善 Azure Workloads 的架構原則。

五個 Pillars：

- **Reliability**：確保可用性與復原能力。
- **Security**：保護應用程式、資料與身分。
- **Cost Optimization**：控制成本並提高資源使用效率。
- **Operational Excellence**：改善部署、監控與維運流程。
- **Performance Efficiency**：有效運用資源並支援負載成長。

各 Pillar 可能彼此取捨，需要依 Business Requirements 做決策。例如高可用性可能提高成本，額外安全控制可能增加延遲或操作複雜度。

### 教學提醒

不需要逐項深講所有架構檢核；本課程後續重點落在 Reliability、Security、Cost 與 Operational Excellence。

---

## Slide 30：高可用性（Availability）與擴展性（Scalability）設計

### 講解目標

區分 Availability、Vertical Scaling、Horizontal Scaling、Autoscaling 與 Stateless 設計。

### 講師講稿

**Availability**：

- 確保服務在預期時間可正常使用。
- 評估 Redundancy、Failure Recovery 與健康監控。
- 使用 Azure Service Features 降低故障風險。

**Scalability**：

- **Vertical Scaling**：增加單一 Instance 的資源。
- **Horizontal Scaling**：增加 Instance 數量。
- **Autoscaling**：依規則或負載調整容量。

設計考量包括：

- Stateless Application Design
- Session State Management
- Database Bottlenecks
- Health Monitoring
- Service Limits

### 教學提醒

可用電梯類比：Scale Up 是換更大的電梯，Scale Out 是增加多部電梯；若只能一個入口，Scale Out 仍可能遇到集中瓶頸。

---

## Slide 31：Azure 安全性與成本最佳化考量

### 講解目標

建立日常 Azure 部署應採用的安全與成本治理原則。

### 講師講稿

Security Best Practices：

- 使用 Least Privilege。
- 優先採用 Microsoft Entra ID。
- 使用 Managed Identity 降低 Credentials Management。
- 保護 Network Connectivity。
- 啟用 Logging 與 Monitoring。

Cost Optimization：

- 選擇合適的 Pricing Tier。
- 避免 Overprovisioning。
- 使用 Tags 分類成本。
- 設定 Budgets 與 Cost Alerts。
- 定期檢視資源使用率。

可直接連結到 Lab：App Service 名稱、Plan、Region 與 SKU 都會影響成本與功能。

### 教學提醒

提醒學員課後刪除未使用的 Resource Group 或停止資源，避免產生不必要費用。

---

# Module 6：Infrastructure as Code 簡介

**時間：** 15 分鐘
**投影片：** Slides 32–34

## Slide 32：Infrastructure as Code（IaC）基礎概念

### 講解目標

理解 IaC 的價值及 Declarative 與 Imperative 的差異。

### 講師講稿

傳統 Infrastructure Provisioning 多使用 Azure Portal 手動建立資源，也就是 Click-Ops。這容易造成：

- 設定差異。
- 難以重複建立一致環境。
- 缺乏清楚的變更歷程。

IaC 使用程式碼定義 Infrastructure，可：

- 納入 Version Control。
- 與 CI/CD整合。
- 提高 Repeatability 與 Consistency。

主要工具：

- Azure Bicep
- ARM Templates
- Terraform

Declarative 描述期望資源狀態；Imperative 描述執行步驟。

### 教學提醒

IaC 不會自行保證架構正確；仍需 Code Review、Policy、測試、變更管理與部署驗證。

---

## Slide 33：Azure Bicep 簡介

### 講解目標

認識 Bicep 的 Declarative 語法、核心組成及簡單部署方式。

### 講師講稿

Azure Bicep 是 Azure 原生的 Declarative IaC Language，透過 ARM 部署及管理 Azure Resources。

主要特色：

- Declarative Syntax
- Parameters
- Resource Declarations
- Modules
- Outputs
- Integration with Azure CLI

投影片範例宣告一個 App Service Plan，並由 `az deployment group create` 部署到 Resource Group。

Bicep 最終會以 ARM 為基礎執行部署，因此仍可使用 ARM 提供的部署、驗證與治理能力。

### 教學提醒

可以簡單區分參數、資源宣告與部署指令，不需在此進行完整語法教學。Day 3 會示範 GitHub Actions 執行 Bicep Deployment。

---

## Slide 34：Bicep Deployment Flow

### 講解目標

理解從 Bicep Source 到 Azure Resource Deployment 的完整流程。

### 講師講稿

依圖解說：

1. 作者撰寫 Bicep 範本。
2. CLI 或 CI/CD 提交部署指令。
3. Bicep 轉換或供 ARM 使用。
4. ARM 驗證並協調資源建立與更新。
5. Azure 回傳部署與資源結果。

Bicep 定義 Infrastructure；ARM 負責資源部署與管理。預覽或新功能的資源支援可能落後於最新 Azure 功能，應確認 Template API 與服務支援。

### 教學提醒

可預告 Day 3 的 CI/CD：透過 Service Principal 或 OIDC 取得權限，執行 Bicep deployment，再驗證資源。

---

# Module 7：Hands-on Lab 1

**時間：** 35 分鐘
**投影片：** Slides 35–39

## Slide 35：Lab 1：實作情境、架構與學習目標

### 講解目標

建立 Lab 情境及預期成果。

### 講師講稿

Lab Title：Deploy ASP.NET Core to Azure App Service。

企業希望將 On-premises 的 ASP.NET Core Web Application 移至 Azure，以降低 Infrastructure Management Cost。

Lab Objectives：

1. 熟悉 Azure Portal。
2. 建立 Azure Resource Group。
3. 建立 Azure App Service。
4. 部署 ASP.NET Core Application。
5. 驗證應用程式正常運作。

Prerequisites：

- Azure Subscription 與 Portal Access。
- ASP.NET Core Sample Application。
- .NET SDK、VS Code 與 Azure CLI。

預期結果是 Application 成功部署並可透過 HTTPS 存取。

### 教學提醒

先確認學員的 Subscription 權限、Region、Quota、.NET SDK 與網路連線，再進入 Portal 操作。

---

## Slide 36：探索 Azure Portal 與 Resource Group

### 講解目標

學會定位 Azure Portal 功能、確認 Subscription，並建立 Resource Group。

### 講師講稿

Step 1：

- 登入 Azure Portal。
- 確認目前使用的 Subscription。
- 熟悉搜尋、Resource、Subscription 與服務導覽。

Step 2：

1. 搜尋 Resource Groups。
2. 選擇 Create。
3. 選擇 Subscription。
4. 輸入 Resource Group Name。
5. 選擇 Azure Region。
6. Review + Create。

建議命名：`rg-appmodernization-dev`

驗證：

- Resource Group 建立成功。
- 位於預期 Subscription。
- Region 符合 Lab 範圍。

### 教學提醒

可請學員與 Azure Account Admin 確認權限，不要把所有資源建立在個人或錯誤的 Subscription。

---

## Slide 37：建立 Azure App Service

### 講解目標

透過 Azure Portal 建立 Web App 與 App Service Plan。

### 講師講稿

建立流程：

1. 在 Portal 搜尋 App Services。
2. 選擇 Create Web App。
3. 選擇 Resource Group。
4. 輸入唯一的 Web App Name。
5. Publish 選擇 `Code`。
6. 選擇合適的 .NET Runtime Stack。
7. 選擇 Operating System。
8. 選擇 Region。

App Service Plan：

- 建立或選擇現有 Plan。
- 選擇符合 Lab 的 Pricing Tier。
- 確認 SKU 是否支援所需功能並估算成本。

建立後：

- Review + Create。
- 等待 Provisioning。
- 確認狀態成功並取得預設 HTTPS URL。

### 教學提醒

Web App Name 必須具全球唯一性。若建立失敗，先檢查名稱、Region、SKU、Quota 或 Subscription 權限。

---

## Slide 38：部署 ASP.NET Core 應用程式

### 講解目標

完成 .NET Sample Application 的 Restore、Build、Publish 與 Deployment。

### 講師講稿

準備 Application：

- 取得 Lab-1 專案：
  `https://github.com/workshop-auzre-app-modernize/quickstart-deploy-aspnet-core-app-service`
- 確認 .NET SDK 與專案 Target Framework 相容。
- 投影片文件支援 .NET 10，可依環境檢查或安裝：
  `winget install dotnet-sdk-10`

Build 與 Publish：

```bash
dotnet restore
dotnet build
dotnet publish -c Release -o ./publish
```

Deployment：

- 可使用 Visual Studio 發佈精靈產生的 ZIP Deployment Package。
- 透過 Deployment Center 或相關部署方式部署到 Azure App Service。

驗證：

- 開啟 App Service Overview。
- 使用預設 HTTPS URL。
- 確認首頁正常顯示。

### 教學提醒

先確認資料夾中存在可執行的 .NET 發佈內容，避免將錯誤的目錄或 ZIP 包含到 Deployment Package。

---

## Slide 39：驗證部署結果與 Troubleshooting

### 講解目標

建立部署驗證清單並能使用 Azure 診斷工具處理常見問題。

### 講師講稿

Deployment Validation Checklist：

- App Service 狀態為 Running。
- Application URL 可正常存取。
- HTTPS 正常運作。
- ASP.NET Core Application 正常啟動。
- Application Settings 符合預期。

常見問題：

- Runtime Version Mismatch。
- Application Startup Failure。
- Incorrect Deployment Package。
- Missing Configuration。
- HTTP 500 或 Application 例外。

Troubleshooting Tools：

- App Service Log Stream。
- Application Logs。
- Deployment Logs。
- Azure Portal Diagnostics。

Lab Completion Criteria：

- 成功建立 Azure App Service。
- 成功部署 ASP.NET Core Application。
- 能透過瀏覽器正常存取。

進階練習可使用精簡版 eShopOnWeb：

`https://github.com/workshop-auzre-app-modernize/eShopOnWeb.git`

### 教學提醒

Troubleshooting 應依序確認部署是否成功、Runtime 是否相容、設定是否完整、日誌是否顯示啟動例外，再調整應用程式或服務設定。

---

# Module 8：課程回顧與 Q&A

**時間：** 15 分鐘
**投影片：** Slide 40

## Slide 40：Day 1 課程總結與重點回顧

### 講解目標

整合 Day 1 的 Azure、Hosting、Modernization 與 IaC 重點，並銜接 Day 2。

### 講師講稿

Azure Fundamentals：

- Cloud Computing Models 與責任分工。
- Regions、Subscriptions 與 Resource Groups。
- ARM 與 Azure Governance。

Application Hosting：

- Azure VM、App Service、Container Apps、AKS 與 Azure Functions。
- 本課程選擇 App Service 作為 ASP.NET Core Replatform 的起點。

Application Modernization：

- 6Rs Strategy 是評估選項，不是固定分類。
- 應依業務需求、技術債、資料相依性與風險決定路徑。
- Well-Architected Framework 提供 Reliability、Security、Cost 與 Operations 的架構考量。

Infrastructure Automation：

- IaC 提高重複性與一致性。
- Azure Bicep 是 Azure 原生 Declarative IaC Language。

Hands-on Achievement：

- 成功建立 Azure Resource Group 與 App Service。
- 成功部署並驗證 ASP.NET Core Application。

Day 2 Preview：

- Application Migration Assessment。
- Azure SQL Database。
- Azure Database Migration Service。
- SQL Server Migration。
- Application 與 Database Integration。

### 建議 Q&A

1. Azure App Service 與 Azure VM 的主要差異是什麼？
2. App Service Plan 與 Web App 有什麼不同？
3. Rehost 與 Replatform 的差異是什麼？
4. 為什麼企業需要 Infrastructure as Code？
5. Application Modernization 為什麼不只是 Cloud Migration？
6. 何時應選擇 Private Endpoint 或 Managed Identity？

### 課程結語

Day 1 建立 Azure Fundamentals，並完成第一階段 ASP.NET Core Application Replatforming。Day 2 將把現代化延伸到 Database Layer。

---

# 投影片之外的講師延伸細節

以下內容不是投影片逐字朗讀稿，而是講師在學員提問、討論或實作卡住時可以使用的延伸脈絡。

## Module 1 延伸說明

### Slide 1：Azure 價值與企業決策

- 雲端不是「新伺服器只是放在別人機房」；真正的價值是可以把 Provisioning、Scaling、Monitoring、Regional Deployment 與 Disaster Recovery 轉成可重複的服務化流程。
- 價值評估不能只比較 VM 月費。應同時評估採購週期、閒置資源、管理人力、版本維護、備援、資安事件處理及系統停機風險。
- Pay-as-you-go 不等於不受控的按量計費。若沒有 Budget、Quota、Tags、Autoscale 與資源定期檢視，雲端支出也可能快速失控。
- Elasticity 和 Scalability 不完全相同：Scalability 是可承載負載成長的能力，Elasticity 是容量能否依工作負載自動增加或縮減。
- Managed Service 可讓團隊專注應用，但不是每個工作負載都適合。高相容性、特殊 OS、除錯權限或授權限制可能仍需要 IaaS。
- 若學員只記得「雲端比較便宜」，可以補充：雲端的主要價值是敏捷、彈性、可靠性與降低管理重複工作；成本優化是持續治理，不是簽約當下保證。
- 可先讓學員估計一間內部伺服器的實際成本，包括電力、機房、網路、備援硬體、採購折舊、License、保固與維運人力，再比較 Azure 價格；這能避免只看 VM 標價。

### Slide 2：On-premises 與 Azure 的責任轉移

- 將系統從 On-premises 移到 Azure，不會立即消除所有系統維運。只是將實體機房、伺服器、網路設備、部分 OS Patch 或 Platform Patch 交由 Azure，原有作業程序仍需改寫。
- 例如 VM 與 On-premises 都可能使用相同作業系統，但 Azure VM 不需要團隊處理實體硬體故障；團隊仍需處理 OS、Middleware、Patch、Backup 與 Application。
- PaaS 並不代表不能產生 Outage；仍需設計 Health Check、Deployment Slot、跨 Instance、高可用性及資料庫復原。
- 若系統高度依賴固定 IP、特殊網路裝置、內部憑證、舊版安裝程式或客製 OS，可能需要先做相容性評估再決定 IaaS 或 PaaS。
- 雲端現代化常出現「只是換地方執行」與「真正改變營運模式」兩種結果；講師應引導學員區分 Lift-and-shift 與可持續交付的現代化。

### Slide 3：IaaS、PaaS、SaaS 的詳細判斷

- IaaS 最常見的決策理由是 OS Control、第三方套件、Legacy Runtime、授權相容性或特殊網路需求。
- PaaS 常見的決策理由是縮短交付時間、減少平台維運、使用內建 Scale、Deployment、TLS 與監控整合。
- SaaS 常見在使用標準化商業功能，例如郵件、協作、CRM 或一般企業文件系統；客戶通常不能控制底層程式碼或平台。
- 即使 SaaS 是供應商管理最多的平台，也不能忽略使用者帳號、群組、權限、資料分類、外部共享、App Consent、MFA 與資料匯出政策。
- 以 ASP.NET Core 為例，不能只看語言是否受支援；部署套件、Linux／Windows 相容性、組態來源、存放檔案、相對路徑、Session、Log 與背景工作都可能影響選擇。
- 一個應用程式可能是組合模式，例如前端 App Service、資料庫使用 Azure SQL、訊息服務使用 Service Bus、商業流程使用 SaaS；不要要求整體只有一個服務模型。
- 可以問學員：「哪一層若出問題會影響業務？」再問：「這一層由誰管理？」藉此形成責任分工思維。

### Slide 4：Shared Responsibility Model 的延伸

- 責任不是只有供應商與客戶二分；若使用 MSAL、SDK 或開源套件，應用程式開發團隊也對相依套件、設定和程式邏輯負責。
- 在 PaaS 中，Azure 負責底層平台，但客戶仍需處理 Application Security、Identity、Dependency、Data Encryption Policy、Backup 設定及應用程式監控。
- 在 IaaS 中，Azure 不等於負責所有 OS 管理；必須確認 VM Image Patch、Antivirus、Agent、Disk Encryption、Backup 與監控由誰負責。
- 「Azure 已啟用高可用性」不代表應用程式設計正確；無狀態性、相依性、資料庫單點、設定同步與 Session State 都可能導致仍有單點。
- 使用者可直接建立 Azure Portal 資源，卻沒有 RBAC、Policy 或 Cost Management；這是責任未落實，不是服務本身不足。

### Slide 5：Region、Availability Zone 與選區

- Region 是地理區域，可能包含一個或多個資料中心；不是單一資料中心名稱。
- Availability Zone 是 Region 內的獨立實體建築或基礎設施分區；一般仍需在區域內服務支援時才可以使用。
- Region Pair 是災難復原規劃上的配對，並不保證自動複寫。跨區復原必須設計資料同步、DNS、流量及手動或自動切換。
- 選區時要確認 Region 是否提供所需服務、Quota、SKU、Zone、Private Link、Managed Identity、Region Pair 及資料復原能力。
- Data Residency 不只看資料中心地點，也可能涉及 Azure Paired Region 的複寫、備份、支援人員或第三方服務位置。
- 延遲低不代表資料符合規範；法規、使用者位置、服務依賴及資料流向都要確認。
- 成本差異可能來自 Resource Price、Data Transfer、Storage Redundancy 與跨區流量；不能只比較 VM 設定。
- 可讓學員評估本課的應用程式：台灣使用者、資料法規、App Service 可用性、Azure SQL 支援及 GitHub Actions 是否可存取該 Region。

### Slide 6：Zone 與 Region Pair 的實務理解

- 單一 VM 即使部署在單一 Zone，仍可能受 VM Size、配額、Zone 容量或地區選擇影響；高可用性通常需要多個 VM 或受管理服務的 Zone-redundant 配置。
- Availability Zone 選擇可降低區域內資料中心故障風險，但不適合替代跨區備份；大型 Regional Failure、區域地震或區域服務中斷仍需另行規劃。
- Azure 服務支援分為 Zone 支援、Zone-redundant 支援及多區域自動容錯，不能一律使用「可選區域」推論。
- Regional Outage 時，DNS、影像、部署管線、金鑰管理、監控及失敗回復流程都可能受影響，需要納入 BCP/DR。
- 講師可問：「只把一個 App Service 放兩個實例，就足以容錯嗎？」接著延伸到資料庫、Storage、DNS、外部依賴及部署來源。

### Slide 7：資源階層與生命週期

- Subscription 不只是計費單位，也是 Deployment Boundary、RBAC Boundary、Quota 與平台限制的管理範圍。
- Management Group 主要用於集中治理策略及角色指派；它不等於財務計費單位。
- Resource Group 是資源部署與生命週期容器，但資源實際位置可能有跨區或跨服務相依性。
- 一個 Resource 可以跨 Resource Group 使用；刪除單一 Resource Group 不一定能回收所有外部相依資源，例如 DNS Zone、Shared Plan 或第三方資源。
- 命名規則應包含專案、環境、Region、資源類型及實例，例如 `rg-appmodernization-dev-tw1`；但 Azure 部分資源名稱本身有全球唯一限制。
- Tags 不會繼承所有子資源；需要時可透過 Azure Policy 自動套用或修正標籤。
- 刪除 Resource Group 前應確認 Lock、Policy、Deployment、CI/CD 自動化及環境所有權。

### Slide 8：ARM 與工具鏈

- Azure CLI、Bicep、Terraform、SDK 與 REST API 都可能最終透過 ARM 進行資源操作，因此資源提供者版本、權限與 Region 支援仍是共同依賴。
- ARM 作為 Control Plane 與 Data Plane 不完全相同；Control Plane 負責建立與管理資源，Data Plane 負責資料存取，例如資料庫內容、Blob 內容或 Queue 訊息。
- `what-if`、Preview、Deployment Validation、Lock 與 Policy 能降低 Iac 或腳本執行失敗或意外變更。
- ARM Deployment Scope 分為 Tenant、Management Group、Subscription 與 Resource Group；Lab 主要使用 Resource Group Deployment。
- 使用服務主體或 GitHub OIDC 部署時，仍需最小權限，不能因 Pipeline 測試方便給予 Contributor 或 Owner 到整個 Subscription。

### Slide 9：Governance 深度

- Azure RBAC 決定誰能管理資源，不應當成資料存取控制；Blob、SQL 或應用程式資料可能需要其專屬存取機制。
- Azure Policy 可限制 SKU、Region、Tag、Diagnostic Setting、Public Network 或資源建立；它不是即時阻止每一個設定變更的防火牆。
- `Deny` 能阻止不符合規則的資源，`Audit` 只會記錄不符合，`Modify` 或 `DeployIfNotExists` 可補償設定。
- Resource Locks 應保護關鍵資源，但不會替代權限控管；Owner 可以刪除或繞過 Lock 的方式取決於角色與實作方式，不能只靠 Lock。
- Tags 是營運分類及成本歸屬，不是自動執行控制。建議用環境、成本中心、Owner、Application、資料分類等標籤。
- 成本治理應結合 Tags、Budgets、Cost Alerts、Anomaly Detection、Advisor Recommendation、Reservations／Savings Plan 及定期資源盤點。
- Policy、RBAC 與 Tag 建議從 Landing Zone 或組織標準開始，而不是在每個 Lab 獨立手動建立。

### Slide 10：治理圖示的延伸

- 治理的實施順序可為：定義組織階層、建立 Subscription、套用 Tags 與命名、設定 Policy、RBAC Least Privilege、Locks、Cost Management、監控與稽核。
- 治理應有例外流程；若有 Development 或時限性資源不符合 Policy，應走申請、時間及自動到期，而不是請每個管理者手動豁免。
- 成本與安全會互相影響，例如冗余度、備份保留、跨區複寫及 Premium SKU 都可能提高費用。
- 治理圖沒有消除個別服務責任；每個資源仍需設定 SKU、網路、診斷、備份及身份。

## Module 2 延伸說明

### Slide 11：Compute 服務選擇

- VM 適合需要完整 OS、Agent、網路或特殊相依性的工作負載，但會承擔 Patch、Hardening、Backup、監控及容量規劃責任。
- App Service 適合無需自主管理 OS 的 Web 或 API 工作負載，並可集中處理 Deployment、TLS、Settings、Identity 及部分監控。
- Container Apps 適合容器化服務、API、背景工作及事件驅動任務，降低 Kubernetes 平台操作需求。
- AKS 適合需要 Kubernetes API、Operator、Service Mesh、DaemonSet、Namespace 或既有 Helm／GitOps 流程的工作負載。
- Functions 適合短暫、事件驅動或排程工作；若長時間執行、常駐連線或需要完整主機控制，應評估 App Service 或 Container Apps。
- Hybrid 或特殊依賴可以使用 VM；現代化不必強制全部改成容器或 Serverless。
- 每個選擇都要與團隊技能成比例。過度現代化可能增加成本與故障面，而不是減少維運負擔。

### Slide 12：Compute Decision Flow

- 決策先問是否需要完整 OS，再問是否已容器化或可以容器化，接著問是否需要 Kubernetes 或事件驅動。
- 若應用程式可以修改但沒有容器需求，App Service 通常比 AKS 或 VM 更適合作為現代化起點。
- 若需要 VM 內特定第三方軟體或 Windows 服務，應先確認 Azure VM SKU、Licensing、Patch 與網路相容性。
- 若團隊已有完整 Kubernetes 平台及可觀測性，AKS 可以提供一致性；若沒有，增加平台成本可能大於應用價值。
- 可使用相依性圖決定哪些元件需要容器化：只移轉 ASP.NET Core API，而資料庫、Redis 或 Blob 不一定需要同步改造。

### Slide 13：Storage、Database 與 Queue

- Blob Storage 不等於單純硬碟；可搭配 Hot／Cool／Archive Tier、Lifecycle Policy、Versioning、Soft Delete、Redundancy 與容器層級存取。
- Managed Disk 適合 OS 或資料庫的區塊設備，而不是應用程式直接存放大量檔案或共享物件。
- Azure Files 可替代部分 SMB 共用，但效能、相容性、VNet 與檔案鎖定需測試。
- Azure SQL Database 是 Managed Relational PaaS；SQL Managed Instance 是共用較高相容性的選項；Azure VM 上的 SQL Server 剛性較高但管理責任較重。
- Cosmos DB 適合全球分散、低延遲、NoSQL 或特定一致性需求；不應只因 NoSQL 需求就取代所有關聯式資料。
- Queue Storage 常用於簡單、低成本的工作佇列；Service Bus 有更完整的企業訊息功能，但成本與設定相對不同。
- 設計訊息處理時應假設 At-least-once Delivery：處理者可能重複收到訊息，需使用冪等性或重複偵測。
- 死信、重試次數、Poison Message、監控及備援處理都比選擇 Queue／Service Bus 名稱更重要。

### Slide 14：Networking 深度

- VNet 是邏輯隔離網路；Subnet 是地址切分，NSG 則是流量規則。
- NSG 規則需要注意方向、來源、目的地、Port、優先序及隱含拒絕規則。
- Public Endpoint 與 Private Endpoint 是不同連線方式；使用 Private Endpoint 後仍需 DNS、Route 與防火牆設定正確。
- Azure Load Balancer 工作於 L4；Application Gateway 及其 WAF 工作於較高層，適合 HTTP(S) 路由與應用層防護。
- PaaS 不一定需要整合進 VNet；但若要限制來源、啟用 Private Link 或對 Private DNS 解析，應評估綁定方式。
- Service Endpoints、Private Endpoints 與直接 VNet Integration 是不同機制；不能只看「都可以限制網路」而混用。
- egress 流量、NAT、On-premises VPN／ExpressRoute、DNS 分割及第三方服務都可能影響應用是否能連通。

### Slide 15：Private Network 圖示

- 圖示應分辨 User 流量、Application 平台流量及 Data Service 流量；三者可能經過不同網路。
- Public IP 位址不一定代表完全公開，仍需受 NSG、Firewall、App Access Restriction 或 WAF 控制。
- Private Endpoint 的 DNS 記錄常是重點；錯誤的 Public DNS 或舊快取會導致仍走 Public Endpoint。
- 若 VNet 內外都需要存取服務，可能需要同時規劃 Private DNS、Public 存取控制及明確連線政策。
- 內部連線並不等於使用者身分正確；即使封閉網路，仍應使用 Managed Identity、Least Privilege 與 TLS。

### Slide 16：Entra ID 與 RBAC

- Authentication 確認「你是誰」，Authorization 確認「你能做什麼」；Azure Portal 登入與應用程式登入不一定共用相同設定。
- Microsoft Entra Group 很適合集中使用者權限；不要直接將所有人員個別指派到 Azure Resource。
- Managed Identity 是沒有需保存密碼的工作負載身分，可分為 System-assigned 與 User-assigned。
- Azure RBAC 可以分配給 User、Group、Service Principal 或 Managed Identity；Scope 應盡可能落在 Resource Group 或單一 Resource。
- Owner 可管理角色指派，Contributor 不一定能管理所有角色指派，Reader 只有讀取權限。
- 應用程式對資源的 Data Access 不一定能用 Azure RBAC 解決，例如 SQL Database 本身仍需建立資料庫 User 或 Microsoft Entra Login。
- Conditional Access、MFA、PIM、Break-glass Account、Token Lifetimes 與應用程式同意權是進階身分治理。

## Module 3 延伸說明

### Slide 17：Hosting Models

- VM Hosting 會保留最多底層控制，但通常不會消除動態規模、部署自動化及監控負擔。
- PaaS 是 App Service Lab 的主要現代化模式，適合快速提供 HTTPS、Scaling、Deployment 與 CI/CD。
- Container 化適合將語言、套件與執行環境打包一致；但容器本身不保證可擴展、無狀態或安全。
- Kubernetes 提供彈性控制，但需要管理 Ingress、Deployment、ConfigMap、Secret、Scaling、Helm、RBAC、Service Mesh 等平台概念。
- Serverless 讓執行資源抽象化，但仍需考慮 Cold Start、執行時間、併發、Dependency、狀態及成本上限。
- 選擇服務時應建立決策矩陣，而不是只看支援的 Runtime；需包含控制度、維運、成本、技能與外部相依。

### Slide 18：App Service 基礎

- App Service Plan 決定運算與費用；Web App 是部署單位。名稱、Runtime 與設定可以分開理解。
- App Service 支援 Windows 或 Linux，但應用程式本身、Native Dependency、檔案系統與授權可能限制選擇。
- Custom Domain、TLS、Managed Certificate、Authentication／Authorization 與 IP 限制可以分別設定。
- App Service 是 PaaS，不代表應用程式自動具有無狀態設計；本機檔案、記憶體 Session 或本機暫存仍需檢查。
- 免費、共用及預覽功能可能隨變化而不同，講師應以 Azure Portal 當下的方案內容為準。
- App Service 的 Scale 能力取決於 Plan SKU；Slot、Autoscale、VNet Integration 或 Private Endpoint 等功能也不是所有方案都可用。

### Slide 19：Plan、Web App 與 Scaling

- 多個 Web Apps 共用 Plan 時會共享 CPU 與記憶體資源；一個應用大量使用資源可能影響其他應用。
- Scale Up 通常適合單一實例瓶頸；Scale Out 需要應用程式支援多實例及負載均衡。
- Deployment Slot 不能取代完整的測試、Smoke Test 或回復策略；Slot Swap 會交換特定設定，需確認 Slot-specific Settings。
- 可用 Slot 進行 Staging、Warm-up、Smoke Test，再 Swap；若設定或相依性有誤，仍可能將錯誤設定推向 Production。
- App Service 的 Scale out 實例數、AutoScale 規則、資料庫連線及外部服務限流都應共同規劃。
- 若 Scale Out 後 Outbound IP、DNS 或相依服務安全規則會變動，應確認網路白名單是否受影響。

### Slide 20：Scale Up／Scale Out 圖示

- Vertical Scaling 改變實例規格，可能需要重新啟動或短暫停機，實際方式取決於平台。
- Horizontal Scaling 增加實例數，可以分散請求但也會增加狀態同步及依賴服務負載。
- Autoscale 應設定冷卻時間、最小／最大實例數及多個規則，避免在臨界值反覆增減。
- Scale out 後不可只依賴 Local Memory Cache；應考慮 Distributed Cache 或將快取失效視為可重建。
- ASP.NET Core Session 可使用 In-memory 或外部化；多實例環境通常需避免依賴單一實例記憶體。
- Session、File Upload、Temporary File、Background Task 排程及 Singleton Job 都可能因多實例而出現重複執行或資料遺失。

### Slide 21：Container Apps、AKS 與 Functions

- Container Apps 不需要管理控制平面，但仍需理解 Container Image、Revision、Ingress、Scale Rule、Identity 與 Secret。
- AKS 負責 Kubernetes Control Plane，但工作節點、節點池、系統元件、網路、儲存及應用生命週期仍需團隊治理。
- Functions 可以部署為專注於短工作量的程式，但主機計畫、執行時間、輸入綁定、輸出綁定及相依套件也會影響成本和可靠性。
- Container Apps 適合以 HTTP 或事件驅動執行容器化服務；AKS 更適合需要 Kubernetes 生態的複雜平台。
- Functions 的程式不應與可監控性、重試、冪等性及輸入驗證脫鉤；事件處理失敗仍需查看 Log、Retry Policy 與 Dead-letter。
- 若應用只是單純 ASP.NET Core Web App，直接 App Service 通常比重新容器化更快、更低維運。

### Slide 22：Container Compute 圖示

- 圖示可解讀為 Managed Level 和 Control Level 的權衡，不應解讀為簡單的「誰比較好」。
- 管理層較高時，平台提供更完整抽象；管理層較低時，團隊需要處理更多網路、儲存或叢集設定。
- Container Image 的安全、依賴更新及漏洞掃描仍由使用者負責，即使平台是 Managed Service。
- AKS 與 Container Apps 都可能使用 Registry、Managed Identity、Private Network、Monitoring 與 Ingress；選擇差異在平台控制與營運模式。
- 團隊的 CI/CD、Observability、Runtime 升級及事件處理能力，可能比實例數先決定服務選擇。

### Slide 23：Hosting 決策

- 決策須包含現有應用相容性、團隊能力、部署頻率、可觀測性、災難復原、成本及未來擴展需求。
- 若系統只是 ASP.NET Core MVC 或 API，App Service 是直接且低維運的起點；不應先假設微服務化或 Kubernetes。
- 若應用需要 Linux Container、Sidecar、多服務路由或 Event-driven Scale，Container Apps 可比純 App Service 更合適。
- 若需要完整 Kubernetes 相容性、Helm、Operator 或企業平台治理，AKS 有較完整能力。
- AKS 的總成本不只節點費用，也包含平台維運、監控、網路、儲存、人才及升級工作。
- 當工作負載是排程、Webhook、Blob Trigger 或短任務時，Functions 通常更貼近事件驅動型需求。
- 完整 OS Control 幾乎是選 VM 的明確原因；但此原因應是實際相容性需求，不只是「熟悉 Windows」。

## Module 4 延伸說明

### Slide 24：現代化驅動與目標

- 現代化不一定是為了省錢；常見驅動包括安全性、技術債、部署速度、合規、Availability、人才或業務功能。
- 高維護成本可能來自跳釘程式、手動部署、無人維護套件、隨機環境或缺乏監控，而不只是伺服器費用。
- Slow Release Cycle 往決定部署頻率；現代化應改善測試、Pipeline、版本控管及回復，而不只是更快上雲。
- Modernization Goals 必須可量化，例如部署時間、恢復時間、故障率、資源使用率、成本及安全合規。
- 若沒有明確目標，團隊可能選擇最流行的架構卻沒有解決原始問題。
- 可使用「現狀一目標一量化指標」的格式，例如「目前部署需半天、目標一天 10 次、每次可 10 分鐘回復」。

### Slide 25：6Rs 詳細區分

- Rehost 把應用搬到新環境，可能改變伺服器平台；但程式本身通常不重寫。
- Replatform 在保留應用架構時改用受管理平台，例如 VM 上的 IIS 改成 App Service。
- Refactor 改善程式或內部設計，但不一定改變整體架構或外部服務模型。
- Rearchitect 將應用拆分為可獨立部署、擴展或交易的元件，例如模組化或微服務。
- Rebuild 是重新實作相同或改進的功能，通常風險與成本最高。
- Replace 是以 SaaS、套件或其他既有產品取代自建功能；要重視資料匯出、整合、授權與退出策略。
- 不同方法論可能將 `Retain`（暫時保留）或 `Retire`（淘汰）納入分類，講師應說明本課採 6Rs 作為常見模型而非唯一標準。

### Slide 26：6Rs 圖示

- 圖中不是要讓學員記住位置，而是理解變革程度、投資、風險與業務價值可能隨策略變化。
- Rehost 通常短期較快，但可能仍保留技術債；Rearchitect 或 Rebuild 可以解決根本問題，但部署與驗證也更複雜。
- 不同元件可以採取不同策略。例如前端 Replatform、資料庫 Replatform、報表功能 Replace。
- 依賴於舊版 .NET、IIS、COM 或 Windows Services 的元件可能不是 Refactor 也不是 Rebuild；先評估相容性再決定。
- 可以先做小型可逆的 Replatform，再以資料、效能或部署痛點決定下一步。

### Slide 27：選擇現代化策略

- 評估應包含 Deployment、Runtime、OS、Network、Storage、Database、Identity、Integration、Licensing、Data Sensitivity 與 Team Skills。
- 技術債不是單看程式碼；還包括手動變更、缺少測試、環境差異、套件過時及無人維運。
- Migration Cost 包含直接費用、團隊工時、測試、停機、外部服務、資料傳輸、回復及新平台人員訓練。
- Database Dependencies 最容易造成應用架構選擇失效；先確認連線字串、交易、Schema、跨資料庫查詢、Feature／版本相容性及備份。
- 本課案例可看作：ASP.NET Core 與 SQL Server 先進入 Azure 平台，Managed Identity 移除資料庫帳密，GitHub Actions 建立持續交付。
- 此案例不是完整現代化；後續仍需容量、監控、WAF、備份、災難復原與安全治理。
- 若學員要求「現代化是否應該直接拆成微服務」，講師可先問業務邊界、資料一致性、部署獨立性及團隊能力是否支持。

### Slide 28：Modernization Roadmap

- Assessment 必須產出工作負載清單、相依性、風險、擁有者、策略及優先順序，而不是只提供架構圖。
- Pilot 或 Replatform 應具有可量化驗證，例如效能、可用性、部署成功率及成本。
- 資料庫、網路、Identity及 CI/CD 通常是跨模組相依，應在 Roadmap 中建立前置項目與相互依賴。
- Roadmap 不應只列單線路徑；應保留回復、Data Cutover、驗證及 2–4 週運行觀察。
- 優先順序可使用價值、風險、成本、相依性、應用成熟度及變更量來決定。
- Day 1 解決 Hosting 起點，Day 2 解決資料層，Day 3 解決 Identity 與交付；講師可強調三天是漸進式現代化。

## Module 5 延伸說明

### Slide 29：Well-Architected Framework

- Five Pillars 是設計權衡框架，不是每項都要達到最高層級的檢查清單。
- Reliability 包含可用性、復原、備份、故障測試及多元失效；不是只啟用兩個實例。
- Security 應涵蓋 Identity、網路、資料、應用程式、稽核及事件回應。
- Cost Optimization 應包含省略過度配置、保留容量、自動縮放、資料生命週期及成本歸屬。
- Operational Excellence 包含監控、部署、Runbook、警示、變更管理及自動化。
- Performance Efficiency 包含正確選擇服務、正確調整規格、快取、非同步處理及效能測試。
- Security 與便利性、Availability 與成本常需要權衡；講師應要求學員說明所選決策的 trade-off。

### Slide 30：Availability 與 Scalability

- Availability 常以百分比表示，但百分比需要搭配測量週期、停機定義與排除維護期間的規則。
- Horizontal Scaling 會在應用層分散負載，但資料庫仍可能成為瓶頸或故障來源。
- Vertical Scaling 簡單，但仍受最大 SKU、平台限制及停機或重新啟動的限制。
- Stateless 應用可以直接增加實例；若依賴本機記憶體或本機磁碟，可能需要重構。
- Health Check 不只檢查 Process，還應確認資料庫、外部依賴及必要設定是否可用。
- Database 連線池、Timeout、Retry、Circuit Breaker及 Bulkhead 可以降低單一相依失敗的擴散。
- Scale 不代表會自動提高 Availability；例如一個區域內三個實例仍可能全部失敗。
- Availability 與 Disaster Recovery 不同：前者維持短期運作，後者面對區域或重大中斷後恢復系統。

### Slide 31：Security 與 Cost

- Least Privilege 應套用於人員、Deployment Pipeline、App Identity 與第三方服務。
- Managed Identity 不會自動取得資料庫或 Blob 權限；仍需設定 Azure RBAC 或資料庫角色。
- Secrets 應存放於 Key Vault，而不是 Application Settings 明文或程式碼；但 Key Vault 也需要網路與 RBAC 設定。
- Network 限制、TLS、WAF、Dependency Security、Dependency Update與 Logging 都屬於完整安全。
- Cost Optimization 不等於總是使用最低 SKU；應確保效能、支援、可用性與維運成本不被犧牲。
- Tags 可支援成本歸屬，但不是成本控管；Budget 與 Alert 提醒支出異常或超過預算。
- 定期檢視未使用的 Resource、過大的 Plan、閒置 Database、舊 Image、Log Retention、Backup保留及 Orphaned IP。
- 進階練習可讓學員比較 `B1`、更高 Plan、Autoscale 與固定實例的成本與可用性差異，但實際價格應以 Azure Pricing Calculator 驗證。

## Module 6 延伸說明

### Slide 32：IaC 基礎

- Click-Ops 難以回答「誰在何時修改了哪項設定」；IaC 可配合 Git、Pull Request 與審核建立變更歷程。
- IaC 不保證所有資源使用相同設定；若有人手動修改，應使用 Drift Detection、Policy 或 Pipeline 再同步。
- Declarative IaC 描述期望狀態，平台負責協調差異；Imperative IaC 描述步驟，順序與重試更容易由程式控制。
- 主要 IaC 工具有不同生態與狀態管理方式；選擇前應確認團隊能力、Azure 支援、State 管理及審核流程。
- IaC 的模組化可建立 Naming、Tag、SKU、Network、RBAC 等組織標準，但也要允許必要例外。
- 源碼若缺少參數、驗證、標籤或部署範圍，可能使 Pipeline 一致地建立錯誤環境；應有 Code Review 與環境參數。

### Slide 33：Bicep

- `param` 用於環境差異、SKU、Region 或名稱；預設值應避免造成跨環境意外衝突。
- `resource` 宣告資源類型、名稱、位置、SKU、屬性及相依性；Bicep 會依相依式或明確 `dependsOn` 建立順序。
- `modules` 可重複使用組織標準，如 App Service、Monitoring、Network；但模組介面應小而明確。
- `outputs` 可將部署後的 URL、端點或 Identity 資料傳回 Pipeline；注意不要輸出密碼或 Secrets。
- `resourceGroup().location` 是在 Resource Group 部署時取得位置；跨區資源仍需明確參數。
- API version 決定可用屬性與平台支援；過舊可能缺少最新功能，過新則可能未在所有區域或環境支援。
- Bicep 的 `.bicepparam` 與環境參數可分離；部署前應使用 `what-if` 或驗證。

### Slide 34：Deployment Flow

- Deployment Flow 應包含 Format、Lint、Validate、What-if、Preview 或 Approval、Deploy 與 Post-deployment Test。
- ARM Deployment 可以建立相依資源，但不等於應用已可正常運作；需額外 Health Probe 或 Smoke Test。
- Bicep Deployment 錯誤可能來自權限、名稱衝突、Region、SKU、Quota、API Version 或相依性；錯誤訊息需逐層查看。
- CI/CD 使用固定密碼時有洩漏及輪替風險；使用 OIDC 或 Managed Identity 可降低長期密鑰。
- 部署參數應來源於受控環境，例如 GitHub Environment、Key Vault 或部署工具；不要將密碼放進 Bicep。
- 完整 IaC 流程應確認資源標籤、Policy、Diagnostic Setting、Lock、Cost 及監控設定，而不只部署 Web App。

## Module 7 Lab 深度延伸

### Slide 35：Lab 情境與架構

- Lab 的核心不是 Azure 操作本身，而是將「傳統應用」轉為 PaaS 託管，並建立可重複部署的流程。
- 在操作前先確認學員帳號是否能建立資源、使用指定 Region，以及是否需要管理者啟用 Subscription。
- Lab 預估會建立 App Service Plan、Web App及可能的 Log/監控資源；學員應了解名稱和成本會出現在訂閱中。
- 若不可建立 App Service，可檢查 Subscription、Policy、Quota、Region 或組織限制，而不是直接更換所有參數。
- 要預留時間讓學員讀取 Portal 建立結果、檔案、URL 與 Resource Group，不只追求完成畫面。

### Slide 36：Resource Group 詳細操作

- 建立 Resource Group 前先確認 Subscription 與 Region；Region 不一定要等於使用者位置，但應符合資源需求與成本。
- Resource Group Name 應使用可辨識環境及應用的命名規則，例如 `rg-<app>-<env>-<region>`。
- 建立成功後可檢查 Tags、Locks、Deployment 記錄及 Access Control；這些都是後續治理基礎。
- 若無權建立 Resource Group，可要求管理者建立並指派 Contributor 至該 Resource Group，而不是提供整個 Subscription 權限。
- Resource Group 的 Region 和資源實際位置不同：部分資源 Metadata 在 RG Region，實際服務可能部署到其他 Region。
- Lab 結束後應刪除 Resource Group 或確認不再需要，避免課後持續產生費用。

### Slide 37：建立 App Service 詳細操作

- 建立前先確認 App Service Name 是否未被任何 Azure 租戶使用；名稱衝突是常見問題。
- `Publish = Code` 表示由部署套件執行應用；若是容器化應用則選擇相應的 Container選項。
- .NET Runtime Stack 的版本需與 Application Target Framework 相容；例如使用舊版或 Preview Target Framework 可能無法直接部署。
- OS 的選擇可能影響 Runtime、Native Dependency、部署方式及路徑相容性；ASP.NET Core 可依需求選 Linux 或 Windows。
- Region 會影響延遲、服務可用性、成本及資料所在位置。
- App Service Plan SKU 決定核心數、RAM、Scale、Slot、VNet 及其他功能；Lab 若只驗證基本運作可使用低成本方案，但需估算課程費用。
- `Review + Create` 後要看驗證結果及成本摘要，不應直接點 `Create` 時忽略警告。
- Provisioning 成功不代表 Application 已啟動或首頁正常；建立後仍需部署與驗證。

### Slide 38：ASP.NET Core 部署細節

- `dotnet restore` 會取得相依套件，應先確認 NuGet Source、網路及憑證；離線環境可能需要私有 Feed。
- `dotnet build` 驗證編輯與編譯；若此步驟失敗，不應進入 Publish。
- `dotnet publish -c Release -o ./publish` 應產生部署所需 DLL、Runtime 設定及靜態檔案；若專案包含前端資產，確認產物已包含它們。
- 部署 ZIP 前應確認 ZIP 內容不是專案根目錄或含多餘資料夾；ASP.NET Core 通常應將產出的內容直接壓縮為 zip。
- 部署方式可包括 Visual Studio Publish、ZIP Deploy、CLI、Deployment Center、GitHub Actions 或其他工具。
- Visual Studio 或本機部署套件不應內含 Production Secret；應使用 App Settings、Key Vault 或 Managed Identity。
- `.NET SDK 10`、Target Framework 與 App Service Runtime 要一致；若部署後出現 500，先看 Log Stream 或 Startup Logs。
- 若使用 `wwwroot`、寫入檔案、Session 或本機 Data，應確認 App Service 的 File System 模型及多實例限制。
- GitHub Repository 的範例專案可能隨時間更新，講師應先用自己的環境驗證目前指令及相容性。

### Slide 39：Troubleshooting 方法

- 先確認資源狀態再確認 Application URL，避免把 Azure 建立問題與程式啟動問題混在一起。
- 如果瀏覽器無法連線，檢查 DNS、HTTPS、App Service Status、Access Restriction、Traffic、以及是否部署。
- 如果收到 HTTP 500，查看 Log Stream、Application Log、Event Log、Startup Assembly、Missing Configuration 或依賴服務。
- 如果收到 `Runtime not found`，檢查 `TargetFramework`、Runtime Stack、Linux／Windows OS 與部署產物。
- 如果 App 無法啟動，檢查 Program.cs／Startup 是否綁定正確 Port、Startup 命令、依賴套件、資料庫連線及 Environment。
- 如果頁面只在本機可用，在 Azure 不可用，檢查硬編碼的 localhost、文件路徑、Absolute URL、憑證及相依服務。
- 部署成功不代表設定正確；應確認 `Configuration`、`Environment Variables`、Managed Identity、Connection Strings及相依資料庫。
- Deployment Slot 或 GitHub Actions 若造成錯誤，檢查 Artifact 來源、分支、Publish Profile、Runtime 與 Secrets。
- 建議講師準備備用 ZIP，以便證明問題來自程式或平台，而非網路或時間。
- Lab Completion Criterion 不應只看 Portal 畫面；應在瀏覽器開啟首頁並記錄 URL。
- 進階 eShopOnWeb 練習時，要特別提醒它可能有資料庫、Identity、Docker 或其他相依性，不等同單純 ASP.NET Core Web App Lab。

## Module 8 延伸說明

### Slide 40：課程回顧與銜接

- 回顧時可讓學員將 Azure VM、App Service、Container Apps、AKS、Functions 按控制／維運／架構需求分組。
- 讓學員說明 Rehost、Replatform、Refactor、Rearchitect、Rebuild 與 Replace 的差異及本課選擇。
- 回顧 Managed Identity、Private Endpoint、Policy、Tags 與 RBAC 的責任分工，不要讓學員只記住產品名稱。
- 說明 Application Modernization 是持續提升可靠性、安全性、交付速度與成本效益，不是一次性的雲端專案。
- Day 2 的 Database Migration 是把應用相依的資料層納入現代化；應提醒資料一致性、Cutover、Rollback及相容性。
- Day 3 的 Managed Identity 與 GitHub Actions 是將安全和自動化納入現代化，不是單純部署自動化。
- 結束前可請學員以一句話描述：「我會如何向主管說明今天為何選 App Service？」
- 建議最後再次提醒課後清除資源或確認預算，避免測試環境持續產生費用。

# Day 1 Speaker Notes 使用建議

## 教學時間配置

| Module | Slides | Duration |
|---|---|---:|
| Microsoft Azure 簡介 | 1–10 | 40 分鐘 |
| Azure 核心服務 | 11–16 | 40 分鐘 |
| Azure 應用程式託管選項 | 17–23 | 40 分鐘 |
| 應用程式現代化策略 | 24–28 | 30 分鐘 |
| Azure 架構設計基礎 | 29–31 | 25 分鐘 |
| Infrastructure as Code 簡介 | 32–34 | 15 分鐘 |
| Hands-on Lab 1 | 35–39 | 35 分鐘 |
| 課程回顧與 Q&A | 40 | 15 分鐘 |
| **Total** | **40 Slides** | **240 分鐘** |

## 講師準備事項

### Azure Environment

- 確認 Azure Subscription 可正常使用。
- 確認學員具有建立 Resource Group、App Service 與相關資源的權限。
- 確認所選 Region 支援 Lab 所需服務及 SKU。
- 確認 App Service Pricing Tier、Quota 與成本。

### Sample Application

- 預先測試 Lab-1 ASP.NET Core Application 的 Restore、Build 與 Publish。
- 確認本機 .NET SDK 與 Target Framework 相容。
- 準備可部署的 ZIP Package。
- 確認 Application 可透過 App Service HTTPS URL 正常存取。

### Lab Preparation

- 預先執行完整 Lab Workflow。
- 準備 Deployment Troubleshooting 指引。
- 準備備用 Deployment Package。
- 確認所有 Lab Resources 可以在課程時間內建立。
- 準備課後清理與成本控制說明。

### 教學原則

- Day 1 以 Azure Fundamentals 與 Hosting Models 為主。
- 避免過度深入 AKS、Networking、Security 與完整 CI/CD。
- 優先建立 Azure Resource Management 的基本觀念。
- 使用 ASP.NET Core Application 串連 Azure Portal、App Service 與現代化策略。
- 將 Identity 與 CI/CD Implementation 留到後續 Day 3。
