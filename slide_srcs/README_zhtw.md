# App Modernization for Azure Slide Structure

本課程為期 3 天，每天 4 小時，共 12 小時，包含 75 頁投影片。

- **Day 1：Azure 基礎與應用程式現代化**
  - 28 Slides
  - 240 分鐘
- **Day 2：應用程式與資料庫移轉至 Azure**
  - 21 Slides
  - 240 分鐘
- **Day 3：安全的應用程式現代化與 DevSecOps**
  - 26 Slides
  - 240 分鐘

---

## Day 1：Azure 基礎與應用程式現代化

**Azure Fundamentals & Application Modernization**

**Slides 1–28 | 240 分鐘**

### Module 1：Microsoft Azure 簡介（40 分鐘）

1. 什麼是 Microsoft Azure？
2. 雲端運算與服務模型：IaaS、PaaS、SaaS
3. Azure 全球基礎架構：Regions 與 Availability Zones
4. Azure 資源組織架構：Management Groups、Subscriptions、Resource Groups 與 ARM
5. Azure 資源管理與治理基礎

### Module 2：Azure 核心服務（40 分鐘）

6. Azure Compute 服務概觀
7. Azure Storage 與 Database 服務
8. Azure Networking 基礎
9. Microsoft Entra ID 與 Azure Role-Based Access Control（RBAC）

### Module 3：Azure 應用程式託管選項（40 分鐘）

10. Azure 應用程式託管模型
11. Azure App Service 基礎
12. Azure App Service 架構：App Service Plans、Web Apps 與 Scaling
13. Azure Container Apps、AKS 與 Azure Functions
14. 如何選擇適合的 Azure 應用程式託管服務

### Module 4：應用程式現代化策略（30 分鐘）

15. 應用程式現代化（Application Modernization）簡介
16. 應用程式現代化的 6Rs 策略
17. 如何選擇適合的應用程式現代化策略

### Module 5：Azure 架構設計基礎（25 分鐘）

18. Azure Well-Architected Framework 簡介
19. 高可用性（Availability）與擴展性（Scalability）設計
20. Azure 安全性與成本最佳化考量

### Module 6：Infrastructure as Code 簡介（15 分鐘）

21. Infrastructure as Code（IaC）基礎概念
22. Azure Bicep 簡介

### Module 7：Hands-on Lab 1（35 分鐘）

**Deploy ASP.NET Core to Azure App Service**

23. Lab 1：實作情境、架構與學習目標
24. 探索 Azure Portal 與 Resource Groups
25. 建立 Azure App Service
26. 部署 ASP.NET Core 應用程式
27. 驗證部署結果與 Troubleshooting

### Module 8：課程回顧與 Q&A（15 分鐘）

28. Day 1 課程總結與重點回顧

---

## Day 2：應用程式與資料庫移轉至 Azure

**Application & Database Migration to Azure**

**Slides 29–49 | 240 分鐘**

### Module 1：應用程式移轉策略（30 分鐘）

29. 應用程式移轉（Application Migration）簡介
30. 應用程式評估（Assessment）與相依性分析（Dependency Analysis）
31. 規劃 Azure 應用程式移轉

### Module 2：應用程式移轉至 Azure（30 分鐘）

32. 將應用程式移轉至 Azure App Service
33. 容器化應用程式移轉：Azure Container Apps 與 AKS

### Module 3：資料庫現代化（35 分鐘）

34. 資料庫現代化（Database Modernization）簡介
35. Azure SQL 部署選項：Azure SQL Database、Managed Instance 與 SQL Server on Azure VMs
36. 如何選擇適合的 Azure SQL 部署模型

### Module 4：Azure Database Migration Service（50 分鐘）

37. Azure Database Migration Service（DMS）簡介
38. SQL Server 資料庫移轉評估（Migration Assessment）
39. Online Migration 與 Offline Migration 比較
40. SQL Server 移轉至 Azure SQL Database 的工作流程

### Module 5：Hands-on Lab 2（50 分鐘）

**Migrate SQL Server to Azure SQL Database**

41. Lab 2：資料庫移轉情境與先決條件
42. 評估 SQL Server 資料庫相容性
43. 準備目標 Azure SQL Database
44. 執行資料庫移轉
45. 驗證移轉後的資料庫
46. 常見資料庫移轉問題與 Troubleshooting

### Module 6：應用程式與資料庫整合（30 分鐘）

47. 將 ASP.NET Core 應用程式連接至 Azure SQL Database
48. Azure SQL 連線設定、Networking 與 Configuration

### Module 7：課程回顧與 Q&A（15 分鐘）

49. Day 2 課程總結與重點回顧

---

## Day 3：安全的應用程式現代化與 DevSecOps

**Secure Application Modernization & DevSecOps**

**Slides 50–75 | 240 分鐘**

### Module 1：DevSecOps 簡介（15 分鐘）

50. DevSecOps 與 Shift-Left Security 簡介
51. 安全的軟體開發與部署生命週期（Secure SDLC）

### Module 2：GitHub Actions CI/CD（25 分鐘）

52. GitHub Actions 簡介
53. 使用 GitHub Actions 建置與部署 ASP.NET Core 應用程式
54. 使用 OIDC Workload Identity Federation 安全部署至 Azure

### Module 3：Infrastructure Automation with Bicep（15 分鐘）

55. 使用 Azure Bicep 實現 Infrastructure Automation
56. 整合 Azure Bicep 與 GitHub Actions 進行基礎架構部署

### Module 4：Microsoft Entra ID 基礎（30 分鐘）

57. Microsoft Entra ID 簡介
58. 現代化身分驗證：OAuth 2.0 與 OpenID Connect（OIDC）
59. Microsoft Entra Application Registration 與 API Permissions

### Module 5：Microsoft Authentication Library（35 分鐘）

60. Microsoft Authentication Library（MSAL）簡介
61. 在 ASP.NET Core 中整合 Microsoft.Identity.Web
62. 實作 Microsoft Entra ID 使用者身分驗證（User Authentication）

### Module 6：Managed Identity 與 Passwordless Authentication（35 分鐘）

63. Azure Managed Identity 簡介
64. System-Assigned 與 User-Assigned Managed Identity 比較
65. 實作 Azure SQL Passwordless Authentication
66. MSAL、Managed Identity 與 GitHub OIDC 身分驗證流程比較

### Module 7：Azure Key Vault（20 分鐘）

67. Azure Key Vault 簡介
68. 使用 Managed Identity 存取 Azure Key Vault

### Module 8：Hands-on Lab 3（45 分鐘）

**Secure and Automate ASP.NET Core Application**

69. Lab 3：安全應用程式架構與實作目標
70. 設定 ASP.NET Core 的 Microsoft Entra ID Authentication
71. 啟用 Managed Identity 與 Azure SQL Passwordless Connectivity
72. 在 ASP.NET Core 中整合 Azure Key Vault
73. 使用 GitHub Actions 自動化應用程式部署

### Module 9：應用程式監控與 Q&A（20 分鐘）

74. 使用 Azure Monitor 與 Application Insights 監控應用程式
75. 最終應用程式現代化架構與課程總結

---

## Slide Distribution Summary

| Day | Slides | Count | Duration |
|---|---|---:|---:|
| Day 1 | 1–28 | 28 | 240 min |
| Day 2 | 29–49 | 21 | 240 min |
| Day 3 | 50–75 | 26 | 240 min |
| **Total** | **1–75** | **75** | **720 min** |
