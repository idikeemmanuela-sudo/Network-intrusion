# Network Intrusion Detection and Prevention System (NIDS/NIPS)

**Project title:** Design and Implementation of a Network Intrusion Detection and Prevention System Using Open-Source Security Tools.

## Project description
This project builds a controlled virtual network monitoring laboratory to identify suspicious network traffic, detect potential attacks, and generate alerts when malicious or abnormal activities are observed. The workflow uses Suricata as the primary IDS, with Wireshark and tcpdump for packet capture and analysis.

## Objective
Design a network monitoring environment that identifies suspicious network traffic, detects potential attacks, and generates alerts when malicious or abnormal activities are detected.

## Requirements taken from the assignment
- Design a virtual network monitoring laboratory.
- Install and configure Suricata or Snort.
- Configure custom detection rules.
- Capture and analyse network packets using Wireshark.
- Detect port-scanning activities.
- Generate controlled ICMP and suspicious TCP traffic.
- Analyse IDS alerts and event logs.
- Demonstrate prevention capabilities where supported by the configured environment.

## Tools
- Kali Linux
- Ubuntu Server
- VirtualBox
- Suricata (selected IDS)
- Wireshark
- tcpdump

Snort is an allowed alternative, but this repository uses Suricata as the main implementation to avoid maintaining two IDS configurations.

## Lab design and addressing
Use an isolated VirtualBox **Internal Network** named `IDS-LAB`. Suggested example addresses (change them if they conflict with your environment):

| VM | Role | Lab interface address |
|---|---|---|
| Kali Linux | Controlled traffic generator | `192.168.50.10/24` |
| Ubuntu Server | Suricata sensor and monitored host | `192.168.50.20/24` |

These addresses are examples for the lab, not facts about your current machines. Do not scan public systems or networks. If package downloads are needed, a second NAT adapter may be temporarily enabled for internet access; keep test traffic on the isolated `IDS-LAB` interface.

### Important monitoring limitation
This starter topology detects traffic sent to the Ubuntu sensor/monitored host. A VM attached to an ordinary VirtualBox Internal Network may not automatically see unicast traffic exchanged only between other VMs. To monitor all network conversations, design a gateway/inline sensor or configure supported port mirroring. Do not claim full-segment visibility unless it has been verified.

## Prerequisites
- VirtualBox installed on the host.
- One Kali Linux VM and one Ubuntu Server VM.
- Administrative access to Ubuntu for installation and configuration.
- Both VMs attached to the same VirtualBox Internal Network (`IDS-LAB`).
- Adequate VM memory and disk space for the selected OS installations.

## Repository structure
```text
network-intrusion-detection-prevention/
├── README.md
├── .gitignore
├── docs/
│   ├── README.md
│   ├── task-overview.md
│   └── architecture.md
├── workflow/
│   ├── README.md
│   └── workflow.md
├── commands/
│   ├── README.md
│   └── commands.sh
├── scripts/
│   └── README.md
├── rules/
│   ├── README.md
│   └── local.rules
├── evidence/
│   ├── README.md
│   ├── screenshots/.gitkeep
│   └── terminal-output/.gitkeep
└── submission/
    ├── README.md
    ├── command-history.txt
    └── final-analysis-template.md
```

## Step-by-step workflow
1. Prepare Kali and Ubuntu VMs and connect their lab adapters to `IDS-LAB`.
2. Assign and verify the lab IP addresses.
3. Install Suricata on Ubuntu.
4. Identify the Ubuntu lab interface and configure `HOME_NET`.
5. Add the custom rules from `rules/local.rules` to Suricata's configured rule directory.
6. Validate the configuration and restart Suricata.
7. Capture traffic with Wireshark or tcpdump.
8. From Kali, send ICMP traffic and perform a limited TCP port scan against the Ubuntu lab address only.
9. Review Suricata alerts and correlate them with packet captures.
10. Complete the analysis and collect genuine evidence.
11. Discuss prevention/IPS mode only if an inline configuration is actually implemented and verified.

Detailed commands, expected results, and evidence guidance are in `workflow/workflow.md`.

## Expected results
- Suricata is installed and its configuration validates.
- Custom rules load successfully.
- ICMP and TCP test traffic is visible in packet captures.
- Relevant rule alerts appear in Suricata logs when matching traffic is observed.
- The report explains what was detected, what was not detected, and any monitoring limitations.

Actual results must be recorded from your own lab. This repository does not contain fabricated alert logs, packet captures, or screenshots.

## Safety and permission
Perform all scans and traffic-generation tests only against the Ubuntu VM you own and have configured for this lab. Keep the test network isolated. Do not use the example commands against public IP addresses, institutional networks, or third-party systems.

## Troubleshooting
- **No traffic visible:** Confirm both VMs use the same Internal Network name and that the correct interface is up.
- **No alerts:** Check `HOME_NET`, rule file path, rule inclusion, Suricata service status, and `eve.json`/`fast.log`.
- **Configuration error:** Run `sudo suricata -T -c /etc/suricata/suricata.yaml` and inspect the reported line and file.
- **No internet for package installation:** Temporarily use a NAT adapter for updates; keep the lab adapter isolated for testing.
- **Permission denied reading logs:** Use `sudo` for protected log files.

## Final verification checklist
- [ ] Kali and Ubuntu VMs are connected to the isolated lab network.
- [ ] Lab addresses and interface names are recorded.
- [ ] Suricata is installed and its configuration test passes.
- [ ] Custom rules are loaded.
- [ ] ICMP test traffic is generated and captured.
- [ ] Controlled TCP scan is run against the Ubuntu lab VM only.
- [ ] Alerts and packet captures are examined.
- [ ] Prevention capability is demonstrated only if supported and verified.
- [ ] Screenshots and terminal evidence are saved.
- [ ] Analysis and recommendations are completed.
- [ ] Submission materials are reviewed.
