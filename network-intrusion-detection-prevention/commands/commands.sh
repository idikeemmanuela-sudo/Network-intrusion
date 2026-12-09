#!/usr/bin/env bash
# Reference command list for the isolated NIDS/NIPS lab.
# Read workflow/workflow.md first. Do NOT run this file as one automated script.
# Replace example addresses and <LAB_INTERFACE> with values verified in your VMs.

# ---------------- UBUNTU SERVER: identify network ----------------
ip -br addr
ip route

# ---------------- UBUNTU SERVER: install Suricata ----------------
sudo apt update
sudo apt install -y suricata
suricata --build-info
sudo systemctl status suricata --no-pager

# ---------------- UBUNTU SERVER: back up and edit configuration ----------------
sudo cp /etc/suricata/suricata.yaml /etc/suricata/suricata.yaml.backup
sudo nano /etc/suricata/suricata.yaml
sudo nano /etc/suricata/rules/local.rules

# Validate before restarting
sudo suricata -T -c /etc/suricata/suricata.yaml
sudo systemctl enable --now suricata
sudo systemctl restart suricata
sudo systemctl status suricata --no-pager

# ---------------- UBUNTU SERVER: capture traffic ----------------
# Replace <LAB_INTERFACE> with the actual interface name.
sudo tcpdump -i <LAB_INTERFACE> -nn -w ~/ids-lab.pcap
sudo tcpdump -nn -r ~/ids-lab.pcap

# ---------------- KALI LINUX: verify reachability ----------------
ip -br addr
ip route
ping -c 4 192.168.50.20

# ---------------- KALI LINUX: limited scan of lab Ubuntu VM only ----------------
nmap -sS -Pn -p 22,80,443,8080 192.168.50.20
# Alternative if SYN scan privileges are unavailable:
nmap -sT -Pn -p 22,80,443,8080 192.168.50.20

# ---------------- UBUNTU SERVER: inspect logs ----------------
sudo ls -lah /var/log/suricata/
sudo tail -n 50 /var/log/suricata/fast.log
sudo tail -n 20 /var/log/suricata/eve.json
sudo journalctl -u suricata --no-pager -n 50
# Optional, if jq is installed:
sudo jq 'select(.event_type == "alert")' /var/log/suricata/eve.json
