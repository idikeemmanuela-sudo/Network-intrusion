# Final analysis report — NIDS/NIPS

## 1. Laboratory environment
- Host operating system:
- VirtualBox version:
- Kali VM version:
- Ubuntu Server version:
- VirtualBox network name/type:
- Kali lab interface and IP:
- Ubuntu lab interface and IP:

## 2. Network architecture
[Insert the final architecture diagram and explain the traffic path.]

## 3. IDS installation and configuration
- Suricata version:
- Configuration file:
- Monitored interface:
- HOME_NET:
- Rule file path:
- Configuration test result:

## 4. Custom detection rules
[Describe each rule, its SID, what traffic it is intended to match, and why it is useful.]

## 5. Test activities and observations
### ICMP test
- Command used:
- Observed packet details:
- Matching alert, if any:

### TCP port-scan test
- Command used:
- Target lab address:
- Ports tested:
- Nmap result:
- Matching Suricata alert, if any:

## 6. Alert and packet analysis
For each event, record timestamp, source, destination, protocol, signature, packet evidence, and interpretation. Distinguish expected test traffic from genuinely unauthorized activity.

## 7. Prevention capability
- Was Suricata configured in inline IPS mode?:
- If yes, describe and provide evidence of a controlled before/after blocking test.
- If no, explain that the implemented configuration provided IDS detection/alerting and state what additional inline design would be required.

## 8. Limitations
[Describe visibility, topology, rule, and test limitations observed.]

## 9. Recommendations
[Provide practical recommendations based on the observations.]

## 10. Conclusion
[Summarize what the lab demonstrated, supported by your actual evidence.]
