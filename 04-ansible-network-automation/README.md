
# Cisco Network Automation Using Ansible and SSH

## Project Overview

This hands-on lab demonstrates network automation using Ansible
to manage multiple Cisco IOS routers from an Ubuntu Linux
control node through SSH.

The objective is to automate network management and verification
tasks without manually connecting to each network device.

## Technologies Used

- Ansible
- Ubuntu Linux
- Cisco IOS
- EVE-NG
- SSH
- TCP/IP
- Network Automation
- Configuration Management

## Network Topology

Ubuntu Linux (Ansible Control Node)
    |
Management Network
    |
    +--- R1: 192.168.17.133
    |
    +--- R2: 192.168.17.137

## IP Addressing

| Device | Management IP | Role |
|--------|---------------|------|
| Ubuntu | DHCP | Ansible Control Node |
| R1 | 192.168.17.133 | Managed Router |
| R2 | 192.168.17.137 | Managed Router |

Router addresses are lab-specific DHCP assignments.

## Project Implementation

1. Created a virtual network topology using EVE-NG.
2. Configured SSH access on two Cisco IOS routers.
3. Installed Ansible and sshpass on Ubuntu Linux.
4. Created an Ansible inventory for both routers.
5. Established SSH connectivity.
6. Used Ansible to execute Cisco IOS verification commands
   across multiple network devices.

## Ansible Installation

```bash
sudo apt-get update
sudo apt-get install ansible -y
sudo apt-get install sshpass -y
ansible --version
which sshpass
```

## Network Verification

```bash
ansible routers -i inventory -m raw -a "show ip interface brief" --ask-pass
```

## Skills Demonstrated

- Network automation and programmability
- Linux system administration
- Cisco IOS configuration
- SSH remote device management
- Ansible inventory management
- Multi-device command execution
- Network connectivity verification
- Network infrastructure troubleshooting

## Project Outcome

Completed a hands-on network automation lab demonstrating
centralized management of Cisco IOS routers using Ansible
and SSH.

This approach can reduce repetitive manual network
administration tasks and improve operational efficiency.

## Learning Reference

Network for You - Ansible Network Automation Lab
https://www.youtube.com/watch?v=p536xOcuoAQ

## Author

Nizam Yaqoubi
CCNA Certified | Systems and Network Engineering
