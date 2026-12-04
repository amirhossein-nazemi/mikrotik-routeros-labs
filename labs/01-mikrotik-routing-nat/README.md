\# MikroTik Routing \& NAT Labs



\## Overview



This lab demonstrates the implementation of a small business network using MikroTik RouterOS v7, Cisco switches, and Windows and Ubuntu clients in PNETLab environment.



The main focus is DHCP Configuration, Routing between separate LAN segments, Source NAT, and internet connectivity verification.



\## Objectives



* Configure WAN connectivity using a DHCP Client.
* Configure two separate LAN networks.
* Implement DHCP services for both LAN segments.
* Establish routing between internal networks.
* Configure Source NAT using masquerade.
* Verify internet connectivity and DNS resolution.
* Identify and troubleshoot connectivity issues.



\## Lab Environment



|    Device    |         Platform          |         Role          |

|--------------|---------------------------|-----------------------|

| R1-Mikrotik  |      Router OS v7 CHR     | Routing, DHCP and NAT |

| SW1-Office   |         Cisco IOS         |   Layer 2 Switching   |

| SW2-IT       |         Cisco IOS         |   Layer 2 Switching   |

| PC1-Windows  |          Windows          |     Office Client     |

| PC2-Linux    | Ubuntu Server 24.04.1 LTS |       IT Client       |

| Internet-WAN |       PNETLab Cloud1      |    WAN Connectivity   |



\*\*Virtualization Environment:\*\* VMware Workstation



\*\*Network Emulator:\*\* PNETLab



\*\*Management Tool:\*\* Mikrotik WinBox, Ultra VNCViewer



\## Network Topology



!\[Network\_Topology](screenshots/01-network-topology.png)



The topology consists of two separate LAN segments connected to a Mikrotik router through Cisco Layer 2 switches.



WAN connectivity is provided through PNETLab Cloud1, connected to VMware NAT network (VMnet8).



\## IP Addressing PLAN



| Device / Interface |    IP Address      | Role |

|--------------------|--------------------|-----------------|

|  MikroTik ether1   |   Dynamic(DHCP)    |       WAN       |

|  MikroTik ether2   |  192.168.10.1/24   | Office Gateway  |

|  MikroTik ether3   |  192.168.20.1/24   |   IT Gateway    |

|  Windows Client    |  192.168.10.20/24  |  Office Client  |

|  Ubuntu Client     |  192.168.20.20/24  |    IT Client    |



Client Addresses shown Above are the addresses assigned during the lab tests.



\### DHCP Configuration



| Network |        Address Pool         |   Gateway    |

|---------|-----------------------------|--------------|

| Office  | 192.168.10.10-192.168.10.20 | 192.168.10.1 |

|   IT    | 192.168.20.10-192.168.20.20 | 192.168.20.1 |



\## Implementation



\### 1. WAN Configuration



A DHCP Client was configured on ether1 to obtain an IP

address and a default route from the upstream NAT network.



!\[WAN DHCP Client](screenshots/03-dhcp-client.png)



\### 2. LAN Configuration



Separate IP addresses were assigned to ether2 and ether3

to establish two independent LAN segments.



!\[IP Addresses](screenshots/02-ip-addresses.png)



\### 3. DHCP Services



Two independent DHCP Servers were configured to provide

automatic IP addressing for the Office and IT networks.



!\[DHCP Servers](screenshots/05-dhcp-servers.png)



!\[DHCP Leases](screenshots/07-dhcp-leases.png)



\### 4. Internal Routing



MikroTik automatically installed connected routes for both

LAN networks.



Communication between the Windows and Ubuntu clients

was successfully established.



!\[Routing Table](screenshots/04-routing-table.png)



\### 5. Source NAT



A Source NAT rule was configured with the following parameters:



| Parameter     |   Value    |

|---------------|------------|

| Chain         |   srcnat   |

| Out Interface |   ether1   |

| Action        | masquerade |



Restricting the NAT rule to the WAN interface prevents

unnecessary address translation between internal networks.



!\[NAT General](screenshots/15-nat-general.png)



!\[NAT Action](screenshots/16-nat-action.png)



\## Verification



\### Internal Connectivity



Bidirectional communication between the Office and IT

networks was successfully verified.



!\[Windows to Linux](screenshots/10-windows-to-linux-ping.png)



!\[Linux to Windows](screenshots/11-linux-to-windows-ping.png)



\### Before NAT



The MikroTik router had internet connectivity, while both

internal clients were unable to reach the external IP address.



!\[Windows Before NAT](screenshots/13-windows-before-nat.png)



!\[Linux Before NAT](screenshots/14-linux-before-nat.png)



\### After NAT



Both clients successfully accessed external IP addresses

and resolved domain names after Source NAT was configured.



!\[Windows Internet Test](screenshots/17-windows-internet-test.png)



!\[Linux Internet Test](screenshots/18-linux-internet-test.png)



\### Test Results



| Test                        | Result           |

|-----------------------------|------------------|

| Router to Internet          | Successful       |

| Windows to Ubuntu           | Successful       |

| Ubuntu to Windows           | Successful       |

| Windows Internet Before NAT | 100% Packet Loss |

| Ubuntu Internet Before NAT  | 100% Packet Loss |

| Windows Internet After NAT  | 0% Packet Loss   |

| Ubuntu Internet After NAT   | 0% Packet Loss   |

| DNS Resolution              | Successful       |

| NAT Counter Verification    | Successful       |



!\[NAT Counters](screenshots/19-nat-counters.png)



\## Troubleshooting



\### Windows Firewall



Initial ICMP connectivity toward the Windows client was

affected by Windows Firewall.



The issue was isolated by temporarily disabling the firewall.

Firewall settings were subsequently adjusted to allow the

required ICMP traffic within the lab environment.



\### Ubuntu Login Recovery



The original credentials of the Ubuntu virtual machine

were unavailable.



Access was recovered through the GRUB boot environment

by resetting the existing local user password.



\### NAT Rule Optimization



The initial masquerade rule did not specify an outgoing

interface.



The rule was refined by specifying ether1 as the outgoing

interface to restrict address translation to WAN traffic.



\### PNETLab WAN Connectivity



Separate VMware network adapters were used:



\- VMnet1 (Host-only): PNETLab management.

\- VMnet8 (NAT): Internet connectivity through Cloud1.



This configuration separates lab WAN connectivity from

the management network.



\## Project Files



\### Device Configurations



\- \[MikroTik Configuration](configs/R1-MikroTik.rsc)

\- \[Office Switch Configuration](configs/SW1-Office.txt)

\- \[IT Switch Configuration](configs/SW2-IT.txt)



\### Lab File



\- \[PNETLab Scenario](lab-files/01-mikrotik-routing-nat.zip)



\### Screenshots



\- \[Complete Screenshot Collection](screenshots/)



\## Reproduction Requirements



\- PNETLab environment

\- MikroTik RouterOS v7 CHR image

\- Cisco Layer 2 switch images

\- Windows client image

\- Ubuntu Server image

\- Working WAN connectivity through Cloud1



Operating system images and virtual disks are not included

in this repository.



Client operating system settings must be configured separately

where required.



The exported lab has not yet been independently re-imported

and verified.



\## Lessons Learned



\- Understanding the difference between routing and NAT.

\- Implementing DHCP services across multiple LAN segments.

\- Verifying connectivity using a structured testing approach.

\- Identifying endpoint firewall-related connectivity issues.

\- Restricting Source NAT to the appropriate WAN interface.

\- Working with multiple vendors and operating systems

&#x20; in a virtualized network environment.

\- Documenting network configurations and troubleshooting results.



\## Status



Completed — Implementation and Connectivity Testing



This project was developed for educational and practical

network engineering purposes in a controlled lab environment.



The configuration is intended for lab use and is not

presented as a production-ready security configuration.



\## Author



Amirhossein Nazemi



Network Engineering | IT Infrastructure | Technical Education









