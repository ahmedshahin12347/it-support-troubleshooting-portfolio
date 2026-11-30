# IP Address and DHCP Issues

## 1. Overview

This case study documents an IP address and DHCP configuration assessment performed on a Windows 10 machine.

The objective is to inspect network adapter configurations, identify DHCP settings, recognize APIPA addresses, and verify default gateway connectivity.

**Environment:**
- Operating System: Windows 10
- Connection Type: Wi-Fi
- Diagnostic Tools: Windows Command Prompt

**Scenario Type:** Practical Network Configuration Assessment

## 2. Problem Description

Incorrect IP configuration or DHCP-related problems can prevent a computer from communicating with other devices or accessing the network.

This assessment examines the available network adapters and identifies their IP addressing configurations.

## 3. Investigation

### Step 1: Inspect Network Adapter Configuration

**Command:**
```cmd
ipconfig /all
```

**Purpose:**

Inspect detailed network configuration, including:
- IPv4 address
- Subnet mask
- Default gateway
- DHCP status
- DNS servers
- Network adapter information

**Result:** Pending Practical Verification.

### Step 2: Check Current IP Configuration

**Command:**
```cmd
ipconfig
```

**Purpose:**

Review the current IPv4 and IPv6 configuration of the available network adapters.

**Result:** Pending Practical Verification.

### Step 3: Test Default Gateway Connectivity

**Command:**
```cmd
ping 192.168.1.1
```

**Purpose:**

Verify whether the computer can communicate with its default gateway.

**Result:** Pending Practical Verification.


## 4. Findings

The investigation identified the following configurations:

### Wi-Fi Adapter
- IPv4 Address: `192.168.1.205`
- Subnet Mask: `255.255.255.0`
- Default Gateway: `192.168.1.1`
- DHCP: Disabled
- The adapter was connected and gateway connectivity was successful.

### VirtualBox Host-Only Adapter
- IPv4 Address: `169.254.172.198`
- DHCP: Enabled
- The adapter had an APIPA address.
- No default gateway was configured.

### WSL Virtual Adapter
- IPv4 Address: `172.29.96.1`
- DHCP: Disabled
- No default gateway was configured.

### Gateway Connectivity
- The default gateway responded successfully.
- Packet Loss: 0%.

## 5. Root Cause and Assessment

No IP connectivity failure was detected on the active Wi-Fi adapter.

The Wi-Fi adapter was configured with DHCP disabled, indicating that it was not obtaining its IPv4 configuration through DHCP.

The VirtualBox Host-Only adapter had an APIPA address. This indicates that automatic IPv4 configuration was used instead of receiving an address through DHCP.

These findings do not necessarily indicate a network problem because virtual adapters may operate in isolated network environments.

No confirmed DHCP failure was identified on the active Wi-Fi connection.

## 6. Resolution

No configuration changes were required.

The active Wi-Fi adapter had a valid IP configuration and successfully communicated with its default gateway.

The APIPA address on the VirtualBox Host-Only adapter was documented without changing its configuration.


## 7. Recommendations

- Verify that the correct network adapter is being investigated.
- Confirm whether the adapter is intended to use DHCP or a static IP.
- Check the IP address, subnet mask, and default gateway.
- Investigate APIPA addresses when they appear on an adapter expected to receive DHCP configuration.
- Avoid changing IP settings before collecting diagnostic evidence.

## 8. Evidence

### Detailed Network Configuration - Part 1
![IP Configuration Part 1](../../screenshots/01-ipconfig-all-part1_blurred.png)

### Detailed Network Configuration - Part 2
![IP Configuration Part 2](../../screenshots/02-ipconfig-all-part2_blurred.png)

### Current IP Configuration and Gateway Connectivity
![IP Configuration and Gateway Test](../../screenshots/03-ipconfig-and-gateway_blurred.png)

## 9. Tools Used

- Windows Command Prompt
- `ipconfig`
- `ipconfig /all`
- `ping`

---

**Scenario Type:** Practical Network Configuration Assessment  
**Environment:** Personal Windows 10 Machine  
**Status:** Completed