# Slow Computer Performance

## 1. Overview

This case study documents a basic Windows system performance assessment.

The objective is to inspect CPU usage, physical memory availability, disk space, and processes consuming the most memory.

**Environment:**
- Operating System: Windows 10
- Diagnostic Tools: Command Prompt and PowerShell

**Scenario Type:** Practical System Performance Assessment

## 2. Problem Description

A computer may experience slow performance due to high CPU usage, insufficient available RAM, low disk space, or resource-intensive background processes.

This assessment collects system information to help identify potential performance bottlenecks.

## 3. Investigation

### Step 1: Check CPU Usage

**Command:**
```cmd
wmic cpu get LoadPercentage
```

**Purpose:**

Inspect the reported CPU load at the time of the assessment.

**Result:** Pending Practical Verification.

### Step 2: Check Physical Memory

**Command:**
```cmd
wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Value
```

**Purpose:**

Inspect total and available physical memory.

**Result:** Pending Practical Verification.

### Step 3: Check Disk Space

**Command:**
```cmd
wmic logicaldisk get Caption,FreeSpace,Size
```

**Purpose:**

Inspect disk capacity and available free space on logical drives.

**Result:** Pending Practical Verification.

### Step 4: Identify Memory-Intensive Processes

**Command:**
```powershell
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 ProcessName,Id,@{Name='MemoryMB';Expression={[math]::Round($_.WorkingSet64 / 1MB,2)}}
```

**Purpose:**

Identify the processes currently using the largest amount of physical memory.

**Result:** Pending Practical Verification.

## 4. Findings

The assessment will document:

- Reported CPU load.
- Total and available physical memory.
- Total and available disk space.
- Processes consuming the most memory.

Actual findings will be added after reviewing the collected results.

## 5. Root Cause Assessment

No root cause will be assigned without sufficient evidence.

High resource usage in a single snapshot does not necessarily indicate a persistent performance problem.

Further investigation may be required to identify the underlying cause.

## 6. Resolution

No processes will be terminated and no system settings will be modified during this assessment.

Any recommended corrective action will depend on the actual findings.

## 7. Recommendations

- Monitor CPU and memory usage over time.
- Investigate applications consistently consuming excessive resources.
- Maintain sufficient free disk space.
- Review unnecessary startup applications when appropriate.
- Avoid terminating unknown system processes.

## 8. Evidence

The following screenshot documents the system performance assessment.

![System Performance Assessment](../../screenshots/performance-assessment.png)

## 9. Tools Used

- Windows Command Prompt
- PowerShell
- `wmic`
- `Get-Process`
- `Sort-Object`
- `Select-Object`

---

**Scenario Type:** Practical System Performance Assessment  
**Environment:** Personal Windows 10 Machine  
**Status:** Completed