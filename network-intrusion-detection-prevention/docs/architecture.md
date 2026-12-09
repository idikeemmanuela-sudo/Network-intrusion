# Network architecture

## Proposed isolated topology

```text
+--------------------------+       VirtualBox Internal Network
| Kali Linux               |       Name: IDS-LAB
| Traffic generator        |-------------------------------+
| Example: 192.168.50.10   |                               |
+--------------------------+                               |
                                                           |
                                                +----------v---------------+
                                                | Ubuntu Server            |
                                                | Suricata IDS / target    |
                                                | Example: 192.168.50.20   |
                                                +--------------------------+
                                                | Suricata alert logs      |
                                                | tcpdump / Wireshark      |
                                                +--------------------------+
```

## Example addressing plan
- Kali: `192.168.50.10/24`
- Ubuntu: `192.168.50.20/24`
- Network: `192.168.50.0/24`
- VirtualBox network type: Internal Network
- Internal Network name: `IDS-LAB`

These are suggested lab-only values. Confirm that the subnet does not conflict with an existing network before assigning them.

## VirtualBox setup
For each VM, open **Settings → Network → Adapter** and enable an adapter attached to **Internal Network**. Enter the exact same network name, `IDS-LAB`, on both VMs. If internet access is needed for package installation, use a separate NAT adapter. Do not bridge the test adapter to a real external network.

## Visibility limitation
Suricata running on Ubuntu will observe packets delivered to Ubuntu. A normal VirtualBox Internal Network does not guarantee that Ubuntu sees unicast packets exchanged solely between Kali and another VM. For full-segment inspection, use a gateway/inline sensor or a verified port-mirroring design. Document the actual visibility achieved.
