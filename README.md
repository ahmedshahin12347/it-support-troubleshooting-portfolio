# IT Support & Troubleshooting Portfolio

A practical IT Support portfolio focused on Windows troubleshooting, network diagnostics, system administration fundamentals, and hands-on technical exercises.

This repository documents practical assessments and controlled lab simulations designed to demonstrate my understanding of common IT Support and Help Desk tasks, troubleshooting methodologies, and Windows diagnostic tools.

The goal is to build practical skills, document technical findings, and create a structured reference for future troubleshooting tasks.

---

## 🎯 Project Objectives

- Practice common IT Support and Help Desk troubleshooting scenarios.
- Develop practical Windows troubleshooting and diagnostic skills.
- Understand network configuration and connectivity fundamentals.
- Gain experience using CMD, PowerShell, and Windows built-in tools.
- Document investigation steps, findings, and possible resolutions.
- Build a reusable technical reference for frequently used Windows commands.

## 🛠️ Skills & Technologies

| Category | Skills & Tools |
|---|---|
| Operating Systems | Windows 10 |
| Networking | TCP/IP, IPv4, DHCP, DNS, Default Gateway, ICMP |
| Network Troubleshooting | Connectivity Testing, DNS Resolution, IP Configuration |
| Command Line | CMD, PowerShell |
| Windows Administration | System Information, Process Management, Windows Services |
| Diagnostic Tools | Task Manager, Device Manager, Resource Monitor |
| Scripting | Windows Batch Scripts (.bat) |
| Documentation & Version Control | Markdown, Git, GitHub |

## 📚 Windows Commands Reference

A dedicated technical reference covering useful Windows commands for IT Support and Help Desk troubleshooting.

The reference explains what each command does, when to use it, its syntax, practical examples, and how to interpret its output.

### Topics Covered

- **Network Configuration:** `ipconfig`, `ipconfig /all`, `ipconfig /release`, `ipconfig /renew`
- **Connectivity Testing:** `ping`, `tracert`, `pathping`
- **DNS Troubleshooting:** `nslookup`, `ipconfig /flushdns`
- **Network Information:** `hostname`, `getmac`, `arp`, `route print`, `netstat`
- **System Information:** `systeminfo`, `whoami`, `WMIC`, `Get-CimInstance`
- **Process Management:** `tasklist`, `taskkill`, `Get-Process`
- **Windows Services:** `Get-Service`
- **Command-Line Environments:** CMD vs PowerShell
- **Troubleshooting Workflows:** Practical command usage for common IT Support scenarios

➡️ **[Open Windows IT Support Commands Reference](commands-reference/README.md)**

---

## 🔧 Troubleshooting Case Studies

This portfolio currently contains eight planned troubleshooting case studies covering common Windows and networking support scenarios.

### ✅ Completed Cases

| # | Case Study | Description |
|---|---|---|
| 01 | [Connectivity Baseline Assessment](troubleshooting/01-connectivity-baseline-assessment/README.md) | Examine network configuration and verify gateway, internet, and DNS connectivity. |
| 02 | [DNS Resolution Issues](troubleshooting/02-dns-resolution-issues/README.md) | Investigate DNS resolution behavior and compare domain resolution with direct IP connectivity. |
| 03 | [IP Address & DHCP Issues](troubleshooting/03-ip-address-and-dhcp-issues/README.md) | Examine IP configuration, DHCP settings, APIPA addresses, and gateway connectivity. |
| 04 | [Slow Computer Performance](troubleshooting/04-slow-computer-performance/README.md) | Assess CPU usage, physical memory, disk space, and running processes. |

### 📌 Planned Cases

| # | Case Study | Description |
|---|---|---|
| 05 | Printer Troubleshooting | Investigate common printer connectivity, driver, and printing issues. |
| 06 | Windows User Account Issues | Explore local user account management and common login problems. |
| 07 | Shared Folder & Permissions | Practice Windows file sharing and access permissions. |
| 08 | Windows Services Troubleshooting | Investigate Windows services and their impact on system functionality. |

---

## 🧪 Troubleshooting Methodology

Each case study follows a structured troubleshooting workflow:

1. **Problem Description** – Understand the reported issue or assessment objective.
2. **Initial Investigation** – Collect relevant system and network information.
3. **Diagnostic Tests** – Use appropriate commands and Windows diagnostic tools.
4. **Findings** – Analyze the collected information and test results.
5. **Root Cause Assessment** – Identify the likely cause when supported by evidence.
6. **Resolution / Recommendations** – Document the applied fix or recommended next steps.
7. **Verification** – Check whether the issue has been resolved, when applicable.
8. **Evidence & Documentation** – Include relevant screenshots, outputs, and technical notes.

### Practical Assessments vs Lab Simulations

Not every case study represents an actual system failure.

- **Practical Assessments:** Examine a working system, collect configuration information, and verify its current behavior.
- **Lab Simulations:** Reproduce or simulate specific troubleshooting conditions in a controlled environment to demonstrate diagnostic techniques.

Each case study identifies its approach and documents findings honestly. Simulated issues are not presented as real incidents, and a potential cause is not treated as a confirmed root cause without supporting evidence.

---

## 📂 Repository Structure

```text
it-support-troubleshooting-portfolio/
│
├── README.md
│
├── commands-reference/
│   └── README.md
│
├── troubleshooting/
│   │
│   ├── 01-connectivity-baseline-assessment/
│   │   └── README.md
│   │
│   ├── 02-dns-resolution-issues/
│   │   ├── README.md
│   │   └── dns-diagnostic.bat
│   │
│   ├── 03-ip-address-and-dhcp-issues/
│   │   ├── README.md
│   │   └── ip-dhcp-diagnostic.bat
│   │
│   ├── 04-slow-computer-performance/
│   │   ├── README.md
│   │   └── performance-diagnostic.bat
│   │
│   ├── 05-printer-troubleshooting/
│   ├── 06-windows-user-account-issues/
│   ├── 07-shared-folder-and-permissions/
│   └── 08-windows-services-troubleshooting/
│
├── screenshots/
│
└── .gitignore
```

---

## 📸 Evidence & Documentation

Screenshots and diagnostic outputs are included in the relevant case studies to demonstrate the investigation process and support documented findings.

Evidence is reviewed before publication. Sensitive information such as device identifiers and MAC addresses is redacted where appropriate, while retaining the technical information needed to understand the results.

---

## 📈 Project Progress

<details>
<summary>Current progress: 4 of 8 case studies completed (50%)</summary>

- [x] 01 – Connectivity Baseline Assessment
- [x] 02 – DNS Resolution Issues
- [x] 03 – IP Address & DHCP Issues
- [x] 04 – Slow Computer Performance
- [ ] 05 – Printer Troubleshooting
- [ ] 06 – Windows User Account Issues
- [ ] 07 – Shared Folder & Permissions
- [ ] 08 – Windows Services Troubleshooting

</details>

This portfolio is continuously updated as new troubleshooting scenarios, practical exercises, and technical documentation are completed.

---

## 👨‍💻 Author

**IT Support & Help Desk Enthusiast**

Focused on developing practical skills in Windows troubleshooting, networking fundamentals, and technical support.

- **GitHub:** [ahmedshahin12347](https://github.com/ahmedshahin12347)

---