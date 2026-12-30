# Workshop Resources

> **Language / 語言：** [繁體中文 (Traditional Chinese)](README_zhtw.md)

This folder contains supporting materials and configuration files for the three-day **App Modernization for Azure** workshop.

## Workshop Documents

- [`Agenda.md`](Agenda.md) - Complete 3-day agenda, including course overview, prerequisites, learning objectives, daily topics, hands-on labs, and expected outcomes.
- [`Administrator Handout.docx`](Administrator%20Handout.docx) - Administrative guidance and setup information for instructors and workshop administrators.

## Presentation PDFs

- [`pdfs/day1.pdf`](pdfs/day1.pdf) - Day 1: Azure fundamentals and application modernization.
- [`pdfs/day2.pdf`](pdfs/day2.pdf) - Day 2: Application and database migration.
- [`pdfs/day3.pdf`](pdfs/day3.pdf) - Day 3: Secure application modernization and DevSecOps.

### Build the workshop PDFs

With Quarto, LaTeX (such as TinyTeX), Chrome or Chrome Headless Shell, and the Microsoft JhengHei font installed, run this in PowerShell from the repository root:

```powershell
.\slide_srcs\render-pdfs.ps1
```

The script renders each day's `index.qmd` and replaces the files in [the PDF folder](pdfs/) only after all three renders succeed.

On pushes to `main`, the [GitHub Pages workflow](../../.github/workflows/publish-github_pages.yml) runs the same script before rendering the site. It uses `-CjkFont 'Noto Sans CJK TC'` on Ubuntu instead of Microsoft JhengHei.

## Azure Configuration

- [`Azure Policy Parameters.json`](Azure%20Policy%20Parameters.json) - Azure Policy parameters that restrict deployments to the approved resource types and the `Taiwan North` location.
- [`Complete Admin Configuration.json`](Complete%20Admin%20Configuration.json) - Consolidated administrator configuration:
  - Azure Policy resource-type and location restrictions.
  - Microsoft Entra tenant requirements for the Day 3 MSAL sign-in lab.
  - Single-tenant web app registration guidance, redirect URI format, permissions, and cleanup recommendations.

