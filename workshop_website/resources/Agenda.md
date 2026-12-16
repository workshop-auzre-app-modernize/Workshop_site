# App Modernization for Azure
## 3-Day Training Workshop Agenda

### Course Information

| Item | Description |
|---|---|
| **Course Title** | App Modernization for Azure |
| **Duration** | 3 Days, 4 Hours per Day |
| **Total Hours** | 12 Hours |
| **Level** | Beginner to Intermediate |
| **Target Audience** | Application Developers, IT Professionals, DevOps Engineers, Solution Architects |
| **Delivery Format** | Instructor-led Training with Hands-on Labs |

### Course Overview

This course introduces participants to modernizing applications using Microsoft Azure. It covers Azure fundamentals, application and database migration, Infrastructure as Code (IaC), CI/CD automation, modern authentication, application security, and monitoring.

The course follows a progressive learning journey:

1. **Day 1: Understand Azure** - Azure fundamentals and application modernization strategies.
2. **Day 2: Migrate to Azure** - Application and database migration.
3. **Day 3: Secure and Automate** - DevSecOps, modern authentication, and infrastructure automation.

---

# Participant Prerequisites

Participants should have basic software development and IT knowledge. **Prior Azure experience is not required.**

### Required Knowledge

- Basic programming knowledge, preferably C# or .NET.
- Familiarity with web applications, APIs, and HTTP/HTTPS.
- Basic understanding of relational databases and SQL.
- Familiarity with Git and source control concepts.
- Basic networking and command-line knowledge.

### Recommended Knowledge

- ASP.NET Core development.
- Microsoft SQL Server fundamentals.
- Basic cloud computing and application deployment concepts.

### Required Accounts & Tools

- **Accounts:** Azure subscription with appropriate permissions, Microsoft Entra ID access, and GitHub account.
- **Development Tools:** Visual Studio Code, .NET SDK, Git, Azure CLI, and a modern web browser.
- **Recommended Tools:** SQL Server Management Studio (SSMS), Bicep VS Code extension, and C# Dev Kit.
- **Workshop Materials:** Instructor-provided ASP.NET Core sample application, SQL Server database, and GitHub repository.

**Note:** Participants do not need prior experience with Azure Bicep, GitHub Actions, MSAL, Managed Identity, or Azure Database Migration Service.

---

# Day 1: Azure Fundamentals & Application Modernization

**Duration:** 4 Hours

### Learning Objectives

By the end of Day 1, participants will be able to:

- Explain fundamental Azure concepts and cloud service models.
- Identify core Azure services for application hosting.
- Compare Azure application hosting options.
- Understand application modernization strategies.
- Explain Infrastructure as Code (IaC) and Azure Bicep fundamentals.
- Deploy a basic web application to Azure.

### Agenda

| Duration | Topic | Key Content |
|---|---|---|
| 40 min | **1. Introduction to Microsoft Azure** | Cloud computing concepts, IaaS/PaaS/SaaS, Azure regions, subscriptions, resource groups, Azure Resource Manager |
| 40 min | **2. Azure Core Services** | Compute, storage, networking, databases, Microsoft Entra ID, Azure RBAC |
| 40 min | **3. Azure Application Hosting Options** | Azure Virtual Machines, Azure App Service, Azure Container Apps, Azure Kubernetes Service (AKS), Azure Functions |
| 30 min | **4. Application Modernization Strategies** | 6Rs migration strategies, rehost, replatform, refactor, rebuild |
| 25 min | **5. Azure Architecture Fundamentals** | Azure Well-Architected Framework, availability, scalability, security, cost optimization |
| 15 min | **6. Introduction to Infrastructure as Code (IaC)** | IaC concepts, declarative vs. imperative deployment, ARM templates, Azure Bicep fundamentals |
| 35 min | **7. Hands-on: Getting Started with Azure** | Azure Portal, resource groups, deploying an ASP.NET Core application to Azure App Service |
| 15 min | **8. Review & Q&A** | Key concepts and service selection |
| **240 min** | **Total** | **4 Hours** |

### Hands-on Lab 1: Deploy an Application to Azure

**Scenario:** Deploy an ASP.NET Core application to Azure App Service.

**Lab Activities:**

1. Explore the Azure Portal.
2. Create an Azure Resource Group.
3. Create an Azure App Service.
4. Deploy the sample ASP.NET Core application.
5. Verify application availability.

**Expected Outcome:** A working ASP.NET Core application hosted on Azure.

---

# Day 2: Application & Database Migration to Azure

**Duration:** 4 Hours

### Learning Objectives

By the end of Day 2, participants will be able to:

- Evaluate application migration strategies.
- Select appropriate Azure hosting services.
- Compare Azure SQL deployment options.
- Understand Azure Database Migration Service (DMS).
- Perform a guided SQL Server database migration.
- Connect a modernized application to Azure SQL Database.

### Agenda

| Duration | Topic | Key Content |
|---|---|---|
| 30 min | **1. Application Migration Strategies** | Application assessment, dependency analysis, rehost vs. replatform vs. refactor |
| 30 min | **2. Application Migration to Azure** | Migration considerations for Azure App Service, Azure Container Apps, and AKS |
| 35 min | **3. Database Modernization on Azure** | Azure SQL Database, Azure SQL Managed Instance, SQL Server on Azure VMs |
| 50 min | **4. Azure Database Migration Service (DMS)** | DMS overview, supported migration scenarios, online vs. offline migration, migration workflow |
| 50 min | **5. Hands-on: Database Migration** | Database assessment, migration configuration, execution, validation |
| 30 min | **6. Application & Database Integration** | Connection strings, networking, application configuration, connectivity validation |
| 15 min | **7. Review & Q&A** | Migration challenges and best practices |
| **240 min** | **Total** | **4 Hours** |

### Hands-on Lab 2: Migrate SQL Server to Azure SQL Database

**Scenario:** Migrate an existing SQL Server database to Azure SQL Database.

**Lab Activities:**

1. Review the existing SQL Server database.
2. Assess database compatibility.
3. Prepare the target Azure SQL Database.
4. Execute the migration using supported migration tooling.
5. Validate migrated database objects and data.
6. Configure the ASP.NET Core application to connect to Azure SQL Database.

**Expected Outcome:** The application deployed on Day 1 connects to its migrated Azure SQL Database.

**Instructor Note:** Validate the selected DMS migration scenario and tooling before the workshop. The planned SQL Server-to-Azure SQL Database DMS exercise should use a supported offline migration workflow.

---

# Day 3: Secure Application Modernization & DevSecOps

**Duration:** 4 Hours

### Learning Objectives

By the end of Day 3, participants will be able to:

- Explain DevSecOps and CI/CD concepts.
- Understand GitHub Actions workflows.
- Understand how Azure Bicep enables automated infrastructure deployment.
- Explain Microsoft Entra ID authentication concepts.
- Implement user authentication using MSAL and Microsoft.Identity.Web.
- Understand Managed Identity and passwordless authentication.
- Integrate Azure Key Vault with Azure applications.
- Understand Azure application monitoring.

### Agenda

| Duration | Topic | Key Content |
|---|---|---|
| 15 min | **1. Introduction to DevSecOps** | DevSecOps principles, shift-left security, secure software delivery |
| 25 min | **2. GitHub Actions CI/CD** | CI/CD fundamentals, workflows, automated Azure deployment, OIDC authentication |
| 15 min | **3. Infrastructure Automation with Bicep** | Bicep deployment, GitHub Actions integration, application vs. infrastructure CI/CD |
| 30 min | **4. Microsoft Entra ID Fundamentals** | Authentication vs. authorization, OAuth 2.0, OpenID Connect, application registration |
| 35 min | **5. Microsoft Authentication Library (MSAL)** | MSAL concepts, Microsoft.Identity.Web, user sign-in, ID tokens vs. access tokens |
| 35 min | **6. Managed Identity & Passwordless Authentication** | System-assigned vs. user-assigned identities, Azure RBAC, Azure SQL authentication |
| 20 min | **7. Azure Key Vault & Secrets Management** | Key Vault fundamentals, secrets management, Managed Identity integration |
| 45 min | **8. Hands-on: Secure Application Modernization** | Entra ID authentication, Managed Identity, Key Vault, prepared GitHub Actions workflow |
| 20 min | **9. Application Monitoring & Q&A** | Azure Monitor, Application Insights, security best practices |
| **240 min** | **Total** | **4 Hours** |

### Hands-on Lab 3: Secure and Automate an ASP.NET Core Application

**Scenario:** Enhance the application migrated during Days 1 and 2 with modern authentication and deployment automation.

**Lab Activities:**

1. Configure Microsoft Entra ID application registration.
2. Enable user authentication using Microsoft.Identity.Web.
3. Demonstrate interactive user sign-in.
4. Enable system-assigned Managed Identity on Azure App Service.
5. Configure passwordless authentication to Azure SQL Database.
6. Access Azure Key Vault using Managed Identity.
7. Run a prepared GitHub Actions workflow.
8. Review application telemetry in Application Insights.

**Expected Outcome:** An application demonstrating modern authentication, passwordless service access, and automated deployment.

**Instructor Note:** The 45-minute lab requires preconfigured Azure resources, identity permissions, and GitHub Actions workflows. Some activities may be instructor-led demonstrations.

---

# End-to-End Workshop Scenario

The workshop uses **one ASP.NET Core application throughout all three days** to demonstrate the complete application modernization journey.

| Day | Application Evolution | Technologies |
|---|---|---|
| **Day 1** | Deploy an existing application to Azure and introduce infrastructure automation | Azure App Service, ARM, Bicep |
| **Day 2** | Migrate the application's database to Azure | Azure SQL Database, Azure DMS |
| **Day 3** | Automate deployment, add authentication, and implement passwordless security | GitHub Actions, Bicep, Entra ID, MSAL, Managed Identity, Key Vault |

---

# Course Summary

| Day | Theme | Primary Learning Outcome |
|---|---|---|
| **Day 1** | Azure Fundamentals & Application Modernization | Understand Azure, modernization strategies, and IaC fundamentals |
| **Day 2** | Application & Database Migration | Migrate applications and databases to Azure |
| **Day 3** | Secure Application Modernization & DevSecOps | Implement authentication, passwordless security, CI/CD, infrastructure automation, and monitoring |
| **Total** | **3 Days** | **12 Instructional Hours** |

### Key Takeaways

Upon completion of the workshop, participants will have gained foundational knowledge and practical experience in six areas:

1. **Cloud Foundations:** Azure services and architecture.
2. **Application Modernization:** Hosting and migration strategies.
3. **Database Modernization:** Azure SQL and Database Migration Service.
4. **Infrastructure Automation:** Bicep and Infrastructure as Code.
5. **DevSecOps:** GitHub Actions, MSAL, Managed Identity, and Key Vault.
6. **Application Operations:** Azure Monitor and Application Insights.

**Training Considerations:**

- Day 1 emphasizes Azure fundamentals because participants may have limited Azure experience.
- Day 2 focuses on application and database migration with a guided lab.
- Day 3 introduces modern authentication, security, and deployment automation.
- Bicep is introduced through concepts and instructor-led demonstrations rather than a full hands-on module.
- All hands-on labs use the same sample application to maintain continuity.
- Each day contains 240 instructional minutes. Breaks are not included.
