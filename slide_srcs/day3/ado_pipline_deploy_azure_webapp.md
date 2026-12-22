# Deploy ASP.NET Core to Azure Web App using Azure Pipelines

This walkthrough uses **Azure Repos or GitHub**, an **Azure DevOps YAML pipeline**, and an existing **Azure App Service Web App**. Example assumes a Linux Web App and a .NET 10 ASP.NET Core project; adjust the SDK version and `appType` for your target.

## Prerequisites

- Azure subscription with permission to create or manage an App Service Web App.
- Azure DevOps organization/project with permission to create pipelines and service connections, and access to a Microsoft-hosted build agent (parallel-job capacity may need enabling).
- ASP.NET Core application committed to Azure Repos Git or GitHub.
- A **.NET 10** runtime stack configured for the Web App (check availability in your target region), or a deployment strategy that supplies its own runtime.

## 1. Prepare the ASP.NET Core project

1. Ensure the repository contains the `.csproj` file and source code, and that the project targets `<TargetFramework>net10.0</TargetFramework>`.
2. Test locally (replace the project path):

   ```bash
   dotnet restore ./src/MyWebApp/MyWebApp.csproj
   dotnet build ./src/MyWebApp/MyWebApp.csproj --configuration Release
   dotnet publish ./src/MyWebApp/MyWebApp.csproj --configuration Release --output ./publish
   ```

3. Commit and push the project to your repository's `main` branch.

## 2. Create the Azure Web App

1. Open the [Azure portal](https://portal.azure.com/) and select **Create a resource > Web App**.
2. Select your subscription and resource group; enter a globally unique Web App name (example: `my-aspnetcore-webapp`).
3. Choose **Code**, **Linux** (for this example), and the **.NET 10 (LTS)** runtime stack.
4. Select a region and an App Service plan suitable for your needs.
5. Review and create the resource. Note its **Web App name**.
6. In **Web App > Settings > Environment variables**, configure required app settings and connection strings. Avoid committing secrets to source control.

## 3. Create an Azure service connection in Azure DevOps

1. Open your Azure DevOps project.
2. Go to **Project settings > Service connections > New service connection**.
3. Select **Azure Resource Manager**.
4. Prefer **App registration (automatic)** with **Workload identity federation**, if your permissions and organization setup allow it.
5. Choose the subscription and, if appropriate, scope to the Web App's resource group.
6. Name the connection `azure-webapp-connection` and save.
7. Authorize only the pipeline that needs the connection when prompted. Ensure the connection's identity has deployment permissions on the target Web App.

## 4. Add `azure-pipelines.yml` to the repository root

Replace the project path, service connection, and Web App name. This example publishes one specified web project to a ZIP package and deploys it.

```yaml
trigger:
  branches:
    include:
      - main

pool:
  vmImage: 'ubuntu-latest'

variables:
  buildConfiguration: 'Release'
  projectPath: 'src/MyWebApp/MyWebApp.csproj'
  azureServiceConnection: 'azure-webapp-connection'
  webAppName: 'my-aspnetcore-webapp'

steps:
- task: UseDotNet@2
  displayName: 'Install .NET SDK'
  inputs:
    packageType: 'sdk'
    version: '10.0.x'

- script: dotnet restore "$(projectPath)"
  displayName: 'Restore dependencies'

- script: dotnet build "$(projectPath)" --configuration $(buildConfiguration) --no-restore
  displayName: 'Build project'

# Optional: add dotnet test for your test project before publishing.
- task: DotNetCoreCLI@2
  displayName: 'Publish web app'
  inputs:
    command: 'publish'
    publishWebProjects: false
    projects: '$(projectPath)'
    arguments: '--configuration $(buildConfiguration) --output $(Build.ArtifactStagingDirectory)/publish'
    zipAfterPublish: true
    modifyOutputPath: false

- task: AzureWebApp@1
  displayName: 'Deploy to Azure Web App'
  inputs:
    azureSubscription: '$(azureServiceConnection)'
    appType: 'webAppLinux'
    appName: '$(webAppName)'
    package: '$(Build.ArtifactStagingDirectory)/publish/*.zip'
```

**For a Windows Web App:** change `appType` to `webApp`. For a different .NET version, change `UseDotNet@2` and ensure the Web App supports the target runtime.

## 5. Create and run the pipeline

1. In Azure DevOps, open **Pipelines > New pipeline**.
2. Choose **Azure Repos Git** or **GitHub**, then select the repository.
3. Choose **Existing Azure Pipelines YAML file** and select `/azure-pipelines.yml` on `main`.
4. Select **Run** (or **Save and run**) and approve service connection access if requested.
5. Watch the restore, build, publish, and deploy steps until the run succeeds.

## 6. Verify deployment

1. In Azure portal, open your Web App and select **Overview**.
2. Open the Web App's default HTTPS hostname.
3. Confirm the app loads and test its important endpoints.
4. If it fails, check **Azure DevOps pipeline logs**, Web App **Log stream**, application settings, runtime compatibility, and deployment logs.

## 7. Confirm continuous deployment

1. Make a small change to the application.
2. Commit and push to `main`.
3. Verify the YAML `trigger` starts a new pipeline run.
4. Once deployment finishes, refresh the Web App and confirm the change appears.

## Troubleshooting checklist

- **Service connection authorization:** authorize the pipeline; check Azure RBAC and connection status.
- **No hosted agents:** request/enable parallel-job capacity or use an authorized self-hosted agent.
- **Wrong ZIP or multiple projects:** check `projectPath`, publish output, and the `package` glob.
- **HTTP 500 or startup failure:** check runtime stack, required environment variables, application logs, and database connectivity.
- **Wrong OS:** `webAppLinux` is for Linux App Service; `webApp` is for Windows.

## .NET 10 notes

- The YAML uses the latest available .NET 10 SDK matching `10.0.x` on the build agent. If the repository pins an SDK in `global.json`, ensure it is compatible or configure `UseDotNet@2` to honor that file.
- The example assumes framework-dependent deployment, so the Web App needs the matching ASP.NET Core runtime.
- Azure App Service supports .NET 10; confirm the stack is selectable in the target region before deployment.

## Official references

- [Azure Pipelines build GitHub repository](https://learn.microsoft.com/azure/devops/pipelines/repos/github?view=azure-devops)
- [Deploy to Azure App Service using Azure Pipelines](https://learn.microsoft.com/azure/app-service/deploy-azure-pipelines)
- [Build, test, and deploy .NET Core projects](https://learn.microsoft.com/azure/devops/pipelines/ecosystems/dotnet-core?view=azure-devops)
- [Connect to Azure with an Azure Resource Manager service connection](https://learn.microsoft.com/azure/devops/pipelines/library/connect-to-azure?view=azure-devops)

- [Azure App Service .NET 10 quickstart](https://learn.microsoft.com/azure/app-service/quickstart-dotnetcore?view=aspnetcore-10.0&tabs=net10)

## Additional resources

- [Azure DevOps Pipelines: Complete CI/CD Guide (2026)](https://dev.to/rahulxsingh/azure-devops-pipelines-complete-cicd-guide-2026-34c8)