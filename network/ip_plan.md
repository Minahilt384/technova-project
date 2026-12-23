# TechNova Secure Solutions
# Module 2: Network Design and IP Addressing

## 1. Introduction

This module demonstrates network design using Cisco Packet Tracer.
A star topology was implemented with three PCs, one switch,
and one server.

## 2. VLSM Subnetting

Given Network: 192.168.20.0/24

VLSM is used to divide the network into smaller subnets
according to host requirements.

| Department | Required Hosts | Subnet | Subnet Mask |
|---|---|---|---|
| Staff | 50 | 192.168.20.0/26 | 255.255.255.192 |
| Developers | 25 | 192.168.20.64/27 | 255.255.255.224 |
| Guests | 10 | 192.168.20.96/28 | 255.255.255.240 |

## 3. VLSM Calculations

Staff:
2^6 - 2 = 62 usable hosts
Subnet size = 64 addresses
Prefix = /26

Developers:
2^5 - 2 = 30 usable hosts
Subnet size = 32 addresses
Prefix = /27

Guests:
2^4 - 2 = 14 usable hosts
Subnet size = 16 addresses
Prefix = /28

## 4. Subnet Addressing Table

| Department | Network Address | First Host | Last Host | Broadcast | Gateway |
|---|---|---|---|---|---|
| Staff | 192.168.20.0 | 192.168.20.1 | 192.168.20.62 | 192.168.20.63 | 192.168.20.1 |
| Developers | 192.168.20.64 | 192.168.20.65 | 192.168.20.94 | 192.168.20.95 | 192.168.20.65 |
| Guests | 192.168.20.96 | 192.168.20.97 | 192.168.20.110 | 192.168.20.111 | 192.168.20.97 |

## 5. Network Topology

Topology Used: Star Topology

Devices:
- 3 PCs
- 1 Cisco 2960 Switch
- 1 Server

All devices are connected to the central switch using
Copper Straight-Through cables.

Advantages:
- Easy to manage and troubleshoot.
- Failure of one cable does not affect other devices.

Disadvantage:
- Failure of the central switch affects the entire network.

## 6. IP Address Configuration

| Device | IP Address | Subnet Mask | Default Gateway |
|---|---|---|---|
| PC0 | 192.168.20.66 | 255.255.255.224 | 192.168.20.65 |
| PC1 | 192.168.20.67 | 255.255.255.224 | 192.168.20.65 |
| PC2 | 192.168.20.68 | 255.255.255.224 | 192.168.20.65 |
| Server0 | 192.168.20.70 | 255.255.255.224 | 192.168.20.65 |

## 7. Cable Selection

Cable Type: Copper Straight-Through

Connections:
- PC0 to Switch
- PC1 to Switch
- PC2 to Switch
- Server0 to Switch

Reason:
Straight-through cables are used to connect end devices
to switches.

## 8. Network Testing

Network connectivity was tested using the ping command.

| Source | Destination | Result | Packet Loss |
|---|---|---|---|
| PC0 | PC1 | Successful | 0% |
| PC0 | PC2 | Successful | 0% |
| PC0 | Server0 | Successful | 0% |

Commands Used:

ping 192.168.20.67
ping 192.168.20.68
ping 192.168.20.70

All three ping tests were successful.

Each test sent 4 packets and received 4 packets.

## 9. Observation

All configured devices successfully communicated
within the Developers subnet.

The star topology functioned correctly.

The configured IP addresses belong to the same subnet.

## 10. Conclusion

A star network topology was successfully implemented
using Cisco Packet Tracer.

VLSM subnetting was calculated for three departments.

Static IP addresses were assigned to the Developers
network devices.

Successful ping tests confirmed network connectivity.