# Question 7 files: Kestrel VPN and admin portal logs

Two log files from the fictional Kestrel Microfinance Bank covering 1 December 2026. All times are West Africa Time (WAT, UTC+1).

| File | What it is | Suggested sourcetype |
| --- | --- | --- |
| `vpn_auth.log` | The SSL VPN's authentication log (key=value format) | `kestrel:vpn` |
| `portal_access.log` | Apache access log of the internal admin portal (combined format) | `access_combined` |

Load both files into a Splunk index called `final_exam`, as you did in Week 7. Everything in these files is fictional.
