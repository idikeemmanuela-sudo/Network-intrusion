# Practical workflow

## Phase 1 — Prepare the virtual laboratory

### Step 1. Create or confirm the VMs
**Where:** VirtualBox host.

Create/confirm a Kali Linux VM and an Ubuntu Server VM. In each VM's network settings, enable an adapter attached to **Internal Network** and use the same name: `IDS-LAB`.

**Expected result:** Both VMs have a lab network adapter attached to the same isolated virtual network.

**Evidence:** `01-virtualbox-lab-network.png` showing both VM network settings.

### Step 2. Configure example addresses
The following is an example only. Use your actual interface name and confirm the subnet is unused.

On Kali, identify the interface:
```bash
ip -br addr
ip route
```
On Ubuntu:
```bash
ip -br addr
ip route
```

Configure static addresses using the network manager appropriate to each installed OS. Do not paste a network configuration blindly: interface names and network configuration tools vary. Example intended addresses are Kali `192.168.50.10/24` and Ubuntu `192.168.50.20/24`.

Verify from both machines:
```bash
ip -br addr
```
From Kali, test the Ubuntu lab address:
```bash
ping -c 4 192.168.50.20
```
**Expected result:** Replies from the Ubuntu VM, if the example address was configured and ICMP is permitted.

**Evidence:** `02-lab-ip-addresses.png` and `03-kali-to-ubuntu-ping.png`.

## Phase 2 — Install Suricata on Ubuntu

### Step 3. Update package information and install
**Where:** Ubuntu Server, normal user with sudo privileges.
```bash
sudo apt update
sudo apt install -y suricata
```
Check the installed version:
```bash
suricata --build-info
```
Check service status:
```bash
sudo systemctl status suricata --no-pager
```
**Purpose:** Installs Suricata and checks whether its service is running. Service startup may need to be completed after configuration.

**Evidence:** `04-suricata-installed.png`.

## Phase 3 — Identify interface and configure Suricata

### Step 4. Identify the Ubuntu lab interface
```bash
ip -br addr
```
Record the interface carrying the Ubuntu lab address. Replace `<LAB_INTERFACE>` in later commands with that real interface name.

### Step 5. Inspect configuration
The usual Debian/Ubuntu configuration file is:
```bash
/etc/suricata/suricata.yaml
```
Make a backup before editing:
```bash
sudo cp /etc/suricata/suricata.yaml /etc/suricata/suricata.yaml.backup
```
Open it:
```bash
sudo nano /etc/suricata/suricata.yaml
```
Find `HOME_NET` and set it to the actual lab subnet. For the example topology:
```yaml
HOME_NET: "[192.168.50.0/24]"
```
Find the `af-packet` interface configuration and ensure the interface is the actual Ubuntu lab interface. Follow the syntax already present in your installed configuration; do not replace the entire YAML file with a short example.

Check the configured rule file list and note the path used for local rules. On Ubuntu packages this is commonly `/etc/suricata/rules/local.rules`, but verify the `rule-files` section in your configuration.

### Step 6. Install the custom rules
Create/open the local rule file:
```bash
sudo nano /etc/suricata/rules/local.rules
```
Copy the rules from this repository's `rules/local.rules`. If your configuration uses a different rule path, use that configured path instead.

Validate configuration before restarting:
```bash
sudo suricata -T -c /etc/suricata/suricata.yaml
```
**Expected result:** Suricata reports a successful configuration test and loads the local rules. Resolve any errors before proceeding.

Restart and enable the service:
```bash
sudo systemctl enable --now suricata
sudo systemctl restart suricata
sudo systemctl status suricata --no-pager
```
**Evidence:** `05-suricata-config-test.png`, `06-custom-rules-configured.png`, `07-suricata-service-running.png`.

## Phase 4 — Capture and inspect packets

### Step 7. Capture on Ubuntu with tcpdump
First confirm the interface:
```bash
ip -br addr
```
Start a bounded capture (replace the interface):
```bash
sudo tcpdump -i <LAB_INTERFACE> -nn -w ~/ids-lab.pcap
```
While it runs, generate test traffic from Kali. Stop tcpdump with `Ctrl+C` after the test.

Read the capture:
```bash
sudo tcpdump -nn -r ~/ids-lab.pcap
```
**Expected result:** Packet summaries corresponding to the traffic generated during the test.

### Step 8. Use Wireshark
Install Wireshark on the machine where you will analyse the capture, if needed. Open `ids-lab.pcap` in Wireshark and inspect ICMP and TCP packets. Useful display filters:
```text
icmp
tcp
tcp.flags.syn == 1 && tcp.flags.ack == 0
```
**Evidence:** `08-wireshark-icmp-capture.png` and `09-wireshark-tcp-capture.png`.

## Phase 5 — Generate controlled test traffic from Kali

Only target the Ubuntu lab VM address that you configured. Do not substitute a public or third-party address.

### Step 9. Generate ICMP traffic
On Kali:
```bash
ping -c 4 192.168.50.20
```
Replace the example address if your Ubuntu lab address differs.

**Expected result:** ICMP echo requests and (if permitted) replies. The packet capture should show the exchange.

### Step 10. Generate limited TCP port-scan activity
On Kali, use a limited scan against the Ubuntu lab VM only:
```bash
nmap -sS -Pn -p 22,80,443,8080 192.168.50.20
```
This checks only the four listed TCP ports. If you prefer not to use SYN scan or lack the required privilege, use:
```bash
nmap -sT -Pn -p 22,80,443,8080 192.168.50.20
```
**Expected result:** Nmap reports the state of the selected ports. The result depends on services and firewall settings; do not expect every port to be open.

**Evidence:** `10-icmp-test-from-kali.png` and `11-limited-nmap-scan.png`.

## Phase 6 — Review alerts and logs

### Step 11. Locate Suricata logs
Common Ubuntu package log locations are:
```bash
sudo ls -lah /var/log/suricata/
```
Inspect fast log if present:
```bash
sudo tail -n 50 /var/log/suricata/fast.log
```
Inspect JSON event log if present:
```bash
sudo tail -n 20 /var/log/suricata/eve.json
```
For readable JSON, if `jq` is installed:
```bash
sudo jq 'select(.event_type == "alert")' /var/log/suricata/eve.json
```
If logs are absent, inspect service status and journal:
```bash
sudo journalctl -u suricata --no-pager -n 50
```
**Expected result:** Alert records should appear only when traffic matches a loaded rule. No alert does not automatically mean the traffic was absent; check interface visibility, rule loading, HOME_NET, and log configuration.

**Evidence:** `12-suricata-alerts.png` and `13-suricata-event-log.png`.

### Step 12. Correlate alerts with packets
For each alert, record:
- timestamp;
- source and destination IP;
- protocol;
- signature/message;
- source/destination ports where applicable;
- corresponding packet-capture observation;
- whether the event was expected test traffic or suspicious activity.

Do not label a controlled lab scan as a real compromise.

## Phase 7 — Prevention / IPS discussion

The assignment asks for prevention capabilities **where supported by the configured environment**. A basic Suricata IDS deployment detects and alerts; it does not automatically block traffic. IPS requires a supported inline traffic path and correct packet-queue/firewall integration. Do not claim prevention merely because an alert was generated.

For this beginner lab, first complete and verify IDS detection. Only attempt IPS mode after the instructor's requirements and VM topology are clear, and only within the isolated lab. Document the mode used, the traffic path, the blocking mechanism, and a before/after test. If inline IPS is not configured, state that prevention was not demonstrated and explain the limitation.

## Phase 8 — Complete evidence and report

Save genuine screenshots in `evidence/screenshots/` and carefully selected text outputs in `evidence/terminal-output/`. Fill in `submission/final-analysis-template.md` using your observed results. Review `submission/README.md` before submitting.
