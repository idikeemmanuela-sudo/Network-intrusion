# Custom Suricata rules

`local.rules` contains simple illustrative signatures for the controlled lab:
- ICMP echo request detection.
- TCP SYN packet detection to the monitored Ubuntu host.
- A thresholded alert for repeated TCP SYN packets from one source.

These are teaching rules, not a complete production detection policy. Rule behavior depends on Suricata version, interface visibility, HOME_NET, and rule loading. Validate with `suricata -T` and confirm alerts against packet captures.
