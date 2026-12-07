# Ethical Hacking: Practical Assessment and Independent Practice

Practice One | Prepared by Victor Akinode | Revised 6 December 2026

## Instructions for learners and candidates

This paper contains seven scenario-based questions. For an instructor-led assessment, answer any four. Each question carries 25 marks, for a total of 100. Independent learners may attempt any or all seven at their own pace; no school enrolment is required.

The scenario. Every question is set at Kestrel Microfinance Bank, a fictional bank in Lagos that has hired you as part of a small, authorised penetration testing team. Each question puts you in a different part of that engagement, from reconnaissance through to the incident response report.

Supporting files. Questions 1, 4, 6 and 7 use the supplied synthetic evidence files. Get them by cloning the public practice repository before you start:

git clone https://github.com/practice-cybersecurity/practice-one.git

cd practice-one/final-exam

Each question tells you which folder to open. Questions 2, 3 and 5 use your own lab machines (DVWA and Metasploitable 2) and the free PortSwigger Web Security Academy, so they need no files.

How your answers are marked. For every practical step, show:

• The exact command or input: what you typed, in full, as text you could copy.

• The output you observed: a screenshot or copied output, with the important part highlighted.

• Your reasoning: what the output means and why you took the next step.

A correct conclusion with no evidence earns very few marks. A clearly reasoned answer with evidence can earn good marks even if the final result is incomplete.

Submission. Submit one PDF report with a cover page (your name, the questions you chose, the date), then one section per question in the order you answered them. Use the reporting structure below wherever a question asks for findings. For self-study, keep the report locally. For an assessment, use the submission channel specified by your instructor.

Deadline: set by the instructor for an assessment; not applicable to independent practice.

Rules of engagement. Test only your own local lab virtual machines and the PortSwigger labs. All evidence is synthetic. Domains use .example, public IP addresses use documentation ranges, and internal IP addresses use private lab space: analyse those files, but never scan, look up or contact anything named in them. Active tests outside this scope are prohibited. For a marked assessment, an out-of-scope attack results in zero marks for the paper.

## Prerequisites and environment

Use Git and a text editor for the supplied files. Questions 2 and 5 require working local DVWA and Metasploitable 2 labs plus Kali/Burp/Metasploit as appropriate. Keep vulnerable VMs on a host-only network and snapshot them before testing. Question 3 requires your own PortSwigger Academy lab instance. Question 7 requires an authorised Splunk environment. These tools and vulnerable targets are not installed by the repository's PostgreSQL Docker Compose file, which belongs to the separate SQL exercise. Use fake lab accounts and data only.

## Reporting template

For each security finding, include: title; affected asset, URL or parameter; severity and rationale; evidence; reproducible steps within scope; impact and limitations; specific remediation; and a retest plan. For incident response, include scope, timeline with timezone, evidence references, containment, eradication, recovery and remaining uncertainty.

## Question 1: Mapping Kestrel's attack surface (25 marks)

Scenario. It is day one of the engagement. A colleague has already collected passive OSINT about the bank, and the bank's IT team ran an authorised Nmap scan of three internal servers for you. Before anyone touches a system, the engagement lead wants to know what the bank looks like from an attacker's point of view and where the team should focus first.

Files: open the q1-recon/ folder and read osint_findings.txt and nmap_internal_scan.txt.

1.  From the OSINT file, identify three pieces of public information that increase the bank's risk. For each one, explain in one or two sentences how an attacker could use it. (5 marks)

2.  From the Nmap output, build a table of every open port listing the host, port, service and version exactly as reported. If a version is absent or uncertain, say so rather than inventing one. (5 marks)

3.  Choose four services that warrant investigation because of their reported version or configuration. For each, identify a relevant CVE or configuration weakness, give a sourced severity rating (or justify your own rating for a configuration issue), and explain the potential impact and preconditions. Cite the vendor advisory or NVD entry and state the CVSS version if used. A version banner alone does not prove vulnerability; distinguish suspected exposure from confirmed exploitability. (8 marks)

4.  Rank the top three targets the team should test first and justify your order. Then draw a short text or draw.io diagram showing how the external footprint (subdomains, VPN, emails) connects to the internal servers. (5 marks)

5.  The file server files01 reports the same FTP and Samba versions as Metasploitable 2. Write the Nmap command you would run against your own Metasploitable 2 VM to confirm those two versions, explain every flag, and include a screenshot of your output. (2 marks)

## Question 2: Testing the customer portal (25 marks)

Scenario. Kestrel's customer portal was built by a contractor who reused code from a training application. The bank has given you a replica to test, and that replica is your own local DVWA. The bank wants to know which classic web weaknesses exist, how serious they are, and exactly how to fix them.

Setup: log in to your DVWA, set DVWA Security to Low, and route your browser through Burp Suite.

1.  SQL injection. On the SQL Injection page, show that the User ID field is injectable. Then retrieve the list of users together with their password hashes. Show the inputs you used, the request as captured in Burp, and the output. Explain why each input worked. (8 marks)

2.  Stored XSS. On the XSS (Stored) page, store a script that runs in the browser of anyone who views the guestbook, and prove it runs with a harmless pop-up. Show your input and the result, and explain why this is more dangerous than reflected XSS. (5 marks)

3.  CSRF. On the CSRF page, build a simple HTML page that changes the logged-in user's password when they open it. Show the HTML, the request it sends, and proof that the password changed. (6 marks)

4.  Reporting. Write each of the three issues as a finding using the reporting template below: title, severity, affected URL and parameter, evidence, steps to reproduce, and specific remediation. (6 marks)

## Question 3: Breaking the login journey (25 marks)

Scenario. Kestrel is launching a new online banking login with usernames, passwords, a one-time code and a password reset feature. The developers built it from the same patterns used in three PortSwigger labs, so the bank has asked you to prove whether those patterns are safe before launch.

Setup: create a free account on the PortSwigger Web Security Academy and use Burp Suite. Each lab gives you its own target, wordlists and test accounts.

1.  Lab: Username enumeration via different responses. Find a valid username and its password, then log in. Show how you configured Burp Intruder (positions, payloads, attack type), which result revealed the valid username and why. (6 marks)

2.  Lab: 2FA simple bypass. Reach the designated lab user's account page without the one-time code. Show the requests involved and explain the flaw in the developer's logic. (6 marks)

3.  Lab: Password reset broken logic. Reset the designated lab user's password and log in as them. Show the request you changed and explain why the server accepted it. (6 marks)

4.  Secure design. For each lab, include the "Congratulations, you solved the lab" screenshot, then write a short set of secure login requirements for Kestrel's developers that would prevent all three flaws. Map the issues to the relevant OWASP Top 10 category, stating the edition used. (7 marks)

## Question 4: Reviewing the KestrelPay mobile API (25 marks)

Scenario. The bank's new mobile app, KestrelPay, talks to an API. A colleague logged in as a fictional test customer, Ada Nwankwo (account 1042), used the app for a few minutes, and captured all the traffic with Burp Suite. Before the app goes live, you have been asked to review that capture.

Files: open the q4-api/ folder and read api_traffic.txt. This is analysis only: do not send any of these requests anywhere.

1.  Copy the access token from Response 1 and decode it locally with CyberChef or a short local script. The supplied token is synthetic; do not upload real tokens to third-party websites. Decoding does not verify the signature. Show the decoded header and payload, convert the iat and exp values to normal dates and times, and state how long the token stays valid. Comment on whether that lifetime is suitable for a banking app. (5 marks)

2.  Find the evidence of an Insecure Direct Object Reference (IDOR). Name the request numbers that prove it, the customers whose data was exposed, and the information exposed. Explain the root cause in the API's design. (7 marks)

3.  Identify two other security weaknesses visible in the capture, quoting the line or request that shows each. Also name one control in the capture that did work correctly, and how you can tell. (6 marks)

4.  Propose a secure design for this API: how object access should be checked, what the token should contain and how long it should live (consider scoped tokens and the audience claim), and how the one-time code endpoint should be protected. Finish with a five-point API security checklist for the developers. (7 marks)

## Question 5: Foothold, privilege review and cleanup (25 marks)

Scenario. During the internal test, the team confirmed that one Kestrel server runs the same outdated services as Metasploitable 2. You will reproduce the attack safely on your own Metasploitable 2 VM to show the bank what an attacker could do once inside the network. Work entirely within your own isolated lab.

Setup: your Kali machine and a Metasploitable 2 VM on a host-only network.

1.  Foothold. Use Metasploit to exploit one vulnerable service on Metasploitable 2 and obtain a shell. Show the module you chose, the options you set, and proof of the shell, such as the output of id or whoami. Explain why the service was exploitable. (8 marks)

2.  Enumeration. From your shell, collect the information an attacker would want next: current user and privileges, operating system and kernel version, other users, and any files or services worth noting. Show the commands and output. (5 marks)

3.  Privilege escalation. If your initial shell is not root, demonstrate one privilege-escalation path inside the isolated VM and show the evidence. If the initial exploit already gives root, document why that happened and analyse a separate potential privilege boundary with evidence and mitigation; do not claim that another escalation occurred. Explain prerequisites and prove the resulting privilege level. (7 marks)

4.  Post-exploitation write-up. Produce a short runbook of what you did: actions taken, artifacts you would have left on the system, and three specific mitigations the bank should apply so this path would not work. Include cleanup or snapshot restoration; do not install persistence. (5 marks)

## Question 6: Reviewing the office Wi-Fi (25 marks)

Scenario. Kestrel's head office has several wireless networks. During an authorised survey you ran airodump-ng for about 40 minutes and saved the result. The bank wants to know which networks are weak and, more urgently, whether anyone is running a rogue access point to trick staff.

Files: open the q6-wireless/ folder and read kestrel_wifi_survey-01.csv. The README explains the MAC address patterns used by the bank's own equipment.

1.  From the access point section, list every network with its security type (Open, WEP, WPA, WPA2, WPA3) and channel. Rank them from weakest to strongest protection and explain what makes the bottom two weak. (6 marks)

2.  One access point is a rogue device: it advertises a trusted network name but is not one of the bank's real access points. Identify it, give two or three clues supporting that conclusion in this scenario, and explain why a MAC prefix alone would not be proof in a real investigation, and explain the attack it is set up to perform. (7 marks)

3.  Using the station (client) section, work out which staff laptops connected to the rogue access point, and what the risk is for those users. Identify one client that is leaking the names of networks it has joined before, and explain why that leak matters. (6 marks)

4.  For your own lab only, write the aircrack-ng workflow you would use to test the strength of the WPA2 Kestrel-Staff passphrase from an existing handshake captured from your own isolated test access point, naming each command and replacing addresses and paths with your own lab values. This is a written workflow; no live deauthentication, nearby network testing or real Kestrel target is required. Then give the bank a Wi-Fi hardening checklist of at least five specific controls. (6 marks)

## Question 7: Detecting the breach and responding (25 marks)

Scenario. A week after the test, Kestrel's security team noticed the admin portal had exported an unusually large file overnight. They have handed you two log files from 1 December 2026 and asked you to find out what happened, build detections so it is caught next time, and write up the incident. Use your own authorised Splunk environment; standalone import instructions are provided in the repository.

Files: open the q7-detection/ folder. Load both vpn_auth.log and portal_access.log into a Splunk index called practice_one, following the standalone import steps in q7-detection/README.md. The README gives the sourcetypes to use.

1.  Find the intrusion. Working through the VPN log, identify the attack used to get in, the external IP address it came from, how many failed attempts occurred and when the successful login occurred, clearly distinguishing the two counts, and which staff account it finally succeeded with. Show the searches you ran and the results, and explain how you can tell this is an attack and not normal staff activity. (8 marks)

2.  Follow what they did. Using the portal access log, reconstruct what the attacker did once logged in, in time order. Identify the export endpoints requested, their HTTP outcomes and the response sizes, quoting the supporting log lines. Distinguish evidence of successful export responses from assumptions about exact file contents or later use of the data. Note two things in those requests that mark the traffic as automated rather than a human using a browser. (6 marks)

3.  Build detections. Write two Splunk detection searches that would have caught this incident: one for the way they broke in, and one for the data theft. For each, give the SPL, say what it returns against this data, and explain how you would avoid it firing on normal staff behaviour. (6 marks)

4.  Respond and report. Map the attack to the relevant MITRE ATT&CK tactics and techniques, then write a short incident response summary: what happened, the containment and recovery steps in order, and which notification obligations should be checked for the fictional Lagos bank, citing current authoritative guidance and stating the facts needed to determine whether notification is required. Do not assume the logs alone settle that legal question. (5 marks)
