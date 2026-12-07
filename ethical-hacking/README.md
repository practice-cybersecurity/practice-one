# Ethical Hacking: Practice Questions and Supporting Files

Use these materials for independent practice, a study group or an instructor-led assessment. Kestrel Microfinance Bank is fictional. The evidence is synthetic: `.example` domains, documentation public IP ranges and private lab IP addresses are illustrative, not live targets.

## Start here

Read the complete [practice questions](QUESTIONS.md). It contains seven questions, a self-contained reporting template, prerequisites and scope. For a marked assessment answer any four, 25 marks each; for self-study choose any or all seven. No school affiliation or previous weekly lesson is required.

```bash
git clone https://github.com/practice-cybersecurity/practice-one.git
cd practice-one/ethical-hacking
```

| Folder | Question |
| --- | --- |
| `q1-recon/` | Q1: Reconnaissance and attack surface |
| `q4-api/` | Q4: API and token security |
| `q6-wireless/` | Q6: Wireless security review |
| `q7-detection/` | Q7: Detection and incident response; includes Splunk import instructions |

Questions 2, 3 and 5 use your own isolated DVWA/Metasploitable 2 machines and your assigned PortSwigger Academy labs. Those environments are not included in this repository. The root PostgreSQL Compose file belongs to the separate SQL exercise and is not needed for these questions.

## Rules of engagement

Analyse the supplied evidence offline. Never scan, resolve, log into or send requests to anything named in the files. Restrict active tests to your own isolated lab machines or the exact Academy instance assigned to you. Keep vulnerable VMs on a host-only network, take snapshots, and do not expose them to a public network. Use only fake lab accounts and data.

For Q6, a written workflow using an existing handshake from your own test access point is sufficient; no live capture or disruption of nearby wireless networks is required.
