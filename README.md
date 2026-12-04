<div align="center">

# ⚡ WinUtil-MAX

**Windows Setup, Debloat, Automation & Dual-Boot Utility Suite (MADMAX Edition)**

<img src="assets/winutil_max_splash.jpg" alt="WinUtil-MAX - MADMAX Edition" width="340" style="border-radius: 14px;" />

[![Docs](https://img.shields.io/badge/Docs-winutil.rinkurapria.dev-E11D48?style=for-the-badge)](https://winutil.rinkurapria.dev/)
[![Stars](https://img.shields.io/github/stars/R-Rinku/winutil-max?style=for-the-badge&logo=github&color=E11D48&labelColor=0D111A)](https://github.com/R-Rinku/winutil-max/stargazers)
[![License](https://img.shields.io/github/license/R-Rinku/winutil-max?style=for-the-badge&color=10B981&labelColor=0D111A)](https://github.com/R-Rinku/winutil-max/blob/main/LICENSE)

Built on [Chris Titus Tech's WinUtil](https://github.com/ChrisTitusTech/winutil) ([official docs](https://winutil.christitus.com/)) with MAX-exclusive utilities and UI.

</div>

---

## Quick Launch (Admin PowerShell)

```powershell
# Stable (main)
irm rinkurapria.dev/win | iex

# Beta / Dev channel
irm rinkurapria.dev/windev | iex
```

Direct GitHub fallback:
```powershell
irm https://raw.githubusercontent.com/R-Rinku/winutil-max/main/winutil.ps1 | iex
```

---

## Core Workspaces & MAX Exclusives

| Area | What It Does |
| :--- | :--- |
| **Install** | Bulk install/uninstall/upgrade apps via WinGet or Chocolatey with bundled icons. |
| **Tweaks** | Reversible privacy, telemetry, services, and Windows preference toggles. |
| **Config** | Enable/disable Windows features, legacy panels, and export/import profiles. |
| **Updates** | Manage Windows Update behavior (Default, Security, or Disable). |
| **Win11 Creator** | Build a custom debloated Windows 11 ISO/USB (TPM/RAM/MSA bypass, driver injection, auto `oscdimg.exe`). |
| **MAX Tab** | Dual-boot BitLocker (No TPM), OneDrive Sync Exclusion Manager, Smart Bulk Rename, Take Ownership, Super God Mode, AI toolkits (Claude Code / OmniRoute), and fast Desktop Shortcut. |

---

## Headless CLI Presets

```powershell
& ([ScriptBlock]::Create((irm rinkurapria.dev/win))) -Preset Standard
```

Supported presets: `Standard` | `Minimal` | `Advanced` | `Enterprise` (locks down risky tweaks)

---

## Local Development & AI Agent Reference

- **Compile GUI script**: `.\Compile.ps1` (add `-Run` to launch)
- **Run tests (Pester 5.8.0)**: `Import-Module Pester -RequiredVersion 5.8.0 -Force; Invoke-Pester -Path 'pester/*.Tests.ps1' -Output Detailed -CI`
- **Source structure**: `functions/` (PowerShell), `config/` (JSON + `icons/`), `xaml/inputXML.xaml` (UI), `docs/` (Astro Starlight)
- **Agent / AI guide**: See [SPEC.md](SPEC.md) and [AGENTS.md](AGENTS.md)
