# DNS Resolution Issues

## 1. Overview

This case study demonstrates how to investigate DNS resolution failures on a Windows 10 machine.

The objective is to identify whether a domain resolution failure is related to an unreachable DNS server or a general internet connectivity problem.

**Environment:**
- Operating System: Windows 10
- Connection Type: Wi-Fi
- Diagnostic Tool: Windows Command Prompt
- Domain Tested: `google.com`

**Scenario Type:** Controlled Lab Simulation

## 2. Problem Description

A DNS resolution failure is simulated by querying a deliberately unreachable DNS server.

The investigation compares the results of querying this server with the results of using the computer's default DNS server.

## 3. Investigation

### Step 1: Verify Public IP Connectivity

**Command:**
```cmd
ping 8.8.8.8
```

**Purpose:**

Check whether external IP connectivity is available independently of DNS resolution.

**Expected Result:** Successful replies from the public IP address.

### Step 2: Test the Unreachable DNS Server

**Command:**
```cmd
nslookup -timeout=2 -retry=1 google.com 192.0.2.1
```

**Purpose:**

Attempt to resolve a domain using a deliberately unreachable DNS server.

**Expected Result:** DNS request timeout or no response from the specified server.

### Step 3: Test the Default DNS Server

**Command:**
```cmd
nslookup google.com
```

**Purpose:**

Compare the previous result with a DNS query using the computer's configured default DNS server.

**Expected Result:** Successful domain resolution.

## 4. Findings

The test results will be used to determine whether:
- Public IP connectivity is available.
- The explicitly specified DNS server responds.
- The default DNS server can resolve the requested domain.

## 5. Root Cause

The simulated failure is caused by using an unreachable DNS server (`192.0.2.1`) for the DNS query.

This is an intentional lab condition, not a fault in the computer's actual network configuration.

## 6. Resolution

The comparison test uses the computer's default DNS server, which is expected to resolve the domain successfully.

No network adapter settings or DNS configurations are modified during this exercise.

## 7. Prevention and Recommendations

- Verify that the configured DNS server is reachable.
- Use a valid and available DNS server.
- Use `nslookup` to isolate DNS resolution problems.
- Test IP connectivity separately from domain resolution.
- Avoid changing network settings before collecting diagnostic evidence.

## 8. Evidence

The following screenshot will document the DNS troubleshooting tests.

![DNS Resolution Troubleshooting](../../screenshots/dns-resolution-test_blurred.png)

## 9. Tools Used

- Windows Command Prompt
- `ping`
- `nslookup`

---

**Scenario Type:** Controlled Lab Simulation  
**Environment:** Personal Windows 10 Machine  
**Status:** Completed