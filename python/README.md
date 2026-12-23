# Module 5: Login Log Investigation

Analysis of `auth_log.csv` (451 login records) using Python, Pandas and Matplotlib in Google Colab.

## Objective
Compare successful and failed logins, find source IPs with unusually high failures, visualize and summarize the results.

## Files
| File | Description |
|---|---|
| `login_log_analysis.py` | Analysis code |
| `suspicious_ips.txt` | IPs with more than 10 failed attempts |
| `block_ips.bat` | Windows firewall commands (generated; no record of execution) |
| `requirements.txt` | Python libraries |
| `screenshots/` | Practical screenshots |

## How to run
Put `auth_log.csv` in this folder, then:

```
pip install -r requirements.txt
python login_log_analysis.py
```

## Results
Successful attempts: **293**, failed attempts: **158**.

| Source IP | Failed attempts | Suspicious (>10) |
|---|---|---|
| 203.0.113.45 | 85 | Yes |
| 198.51.100.23 | 42 | Yes |
| 192.0.2.77 | 12 | Yes |
| 192.168.20.31 | 7 | No |
| 198.51.100.88 | 6 | No |

## Key findings
- 203.0.113.45 had 85 failed attempts and also a successful login as `admin` at 2026-12-10 02:41:12. This needs investigation.
- Most targeted usernames: root (24), admin (24), test (23), guest (16), administrator (16).
- Busiest hours: 02:00, 03:00 and 09:00.

## Conclusion
Pandas can highlight suspicious authentication patterns. The threshold is an indicator for review, not proof of an attack.

## Screenshots

![01_load_data](screenshots/01_load_data.png)

![02_success_vs_failed_top5](screenshots/02_success_vs_failed_top5.png)

![03_suspicious_ips](screenshots/03_suspicious_ips.png)

![04_bar_chart_code](screenshots/04_bar_chart_code.png)

![05_bar_chart_output](screenshots/05_bar_chart_output.png)

![06_save_results_firewall](screenshots/06_save_results_firewall.png)

![07_extensions](screenshots/07_extensions.png)

![08_findings](screenshots/08_findings.png)
