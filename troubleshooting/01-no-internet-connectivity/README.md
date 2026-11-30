# Connectivity Baseline Assessment

## 1. Overview

This case study documents a basic network connectivity assessment performed on a Windows 10 machine.

The goal was to verify network configuration, gateway connectivity, public IP reachability, and DNS resolution.

**Environment:**
- Operating System: Windows 10
- Connection Type: Wi-Fi
- Network Adapter: Realtek RTL8821CE
- Default Gateway: `192.168.1.1`
- DNS Server: `192.168.1.1`

## 2. Investigation

### Step 1: Check Network Configuration

**Command:**
```cmd
ipconfig /all
```

**Observations:**
- The active Wi-Fi adapter had a valid IPv4 address.
- IPv4 Address: `192.168.1.205`
- Subnet Mask: `255.255.255.0`
- Default Gateway: `192.168.1.1`
- DNS Server: `192.168.1.1`
- DHCP was disabled on the Wi-Fi adapter.

### Step 2: Test Default Gateway Connectivity

**Command:**
```cmd
ping 192.168.1.1
```

**Purpose:**

Verify communication between the computer and the local router.

**Result:** Successful.

### Step 3: Test Public IP Connectivity

**Command:**
```cmd
ping 8.8.8.8
```

**Purpose:**

Check connectivity to an external public IP address without depending on DNS resolution.

**Result:** Successful.

### Step 4: Test DNS Resolution

**Command:**
```cmd
nslookup google.com
```

**Observations:**
- DNS Server: `192.168.1.1`
- The domain was successfully resolved.
- Both IPv4 and IPv6 addresses were returned.

**Result:** Successful.

### Step 5: Test Domain Connectivity

**Command:**
```cmd
ping google.com
```

**Purpose:**

Verify domain name resolution followed by ICMP connectivity testing.

**Result:** Successful.

## 3. Findings

The investigation confirmed that:
- The computer had a valid IPv4 configuration.
- The default gateway was reachable.
- External IP connectivity was working.
- DNS resolution was successful.
- Domain connectivity testing was successful.

## 4. Conclusion

No internet connectivity issue was detected during this assessment.

All performed connectivity tests completed successfully.

This assessment serves as a baseline for future troubleshooting scenarios.

## 5. Important Notes

- A successful ping does not guarantee that every internet service is working.
- A successful DNS lookup confirms name resolution, not full application connectivity.
- An adapter using a static IP configuration is not necessarily misconfigured.
- Virtual network adapters may have different configurations from the active physical network adapter.

## 6. Tools Used

- Command Prompt (CMD)
- `ipconfig`
- `ping`
- `nslookup`

---

**Scenario Type:** Practical Connectivity Assessment  
**Environment:** Personal Windows 10 Machine  
**Status:** Completed

## 7. Evidence

### Network Configuration
![Network Configuration](../../screenshots/01-network-configuration_blurred.png)

### Gateway and Public IP Connectivity
![Connectivity Tests](../../screenshots/02-connectivity-tests_blurred.png)

### DNS Resolution and Domain Connectivity
![DNS Resolution](../../screenshots/03-dns-resolution_blurred.png)