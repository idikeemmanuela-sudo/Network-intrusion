# Evidence collection guide

Capture genuine evidence as you perform the lab. Do not create or edit screenshots to imply a result that did not occur.

| Suggested filename | Capture when | What it demonstrates |
|---|---|---|
| `01-virtualbox-lab-network.png` | After configuring both VM adapters | Both VMs use the same isolated Internal Network |
| `02-lab-ip-addresses.png` | After assigning addresses | Actual Kali and Ubuntu lab addresses |
| `03-kali-to-ubuntu-ping.png` | After connectivity test | ICMP reachability result |
| `04-suricata-installed.png` | After installation | Installed Suricata version/service |
| `05-suricata-config-test.png` | After `suricata -T` | Configuration validation |
| `06-custom-rules-configured.png` | After editing local rules | Custom signatures in the rule file |
| `07-suricata-service-running.png` | After service restart | Service status |
| `08-wireshark-icmp-capture.png` | During/after ICMP test | ICMP packet details |
| `09-wireshark-tcp-capture.png` | During/after TCP test | TCP packet details |
| `10-icmp-test-from-kali.png` | After ping | Controlled ICMP generation |
| `11-limited-nmap-scan.png` | After limited scan | Test scan against the Ubuntu lab VM |
| `12-suricata-alerts.png` | After reviewing alerts | Actual detection alerts |
| `13-suricata-event-log.png` | After reviewing EVE JSON | Event log evidence |

Save screenshots in `evidence/screenshots/`. Save small, sanitized text outputs in `evidence/terminal-output/`. Avoid committing large packet captures or sensitive traffic without permission; the `.gitignore` excludes PCAP files by default.
