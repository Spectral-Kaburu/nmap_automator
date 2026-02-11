# NMAP AUTOMATOR

Scans given IP/URL both deeply and quickly, separately ofcourse. It uses the results gotten to query AI to look for possible exploits of each and every port found.
A file/vuln is then constructed pertaining to the vulnerability in question and how to exploit it.

✅ Multi-threaded: FAST (30s) + DEEP (10min) scans simultaneously
✅ Per-vuln files: exploit_http_80.md, exploit_ssh_22.md  
✅ Live notifications: Popup + sound for EVERY file created
✅ Kali-ready: Desktop notifications, inotify file watching
✅ IP hiding: Scans anonymized (TARGET instead of real IP)
✅ Summary report: All findings in one file
✅ Extensible: Easy AI API swap, IP list upgrade

1. **Smart Scan Profiling**
   - Auto-detect OS/fingerprints → custom NSE scripts
   - VxWorks/Embedded → ICS-specific scripts
   - Cloud → AWS/Azure vuln checks

2. **Output Intelligence**
   - Parse + enrich: CVE lookup, exploit paths
   - Risk scoring per service (CVSS auto-pull)
   - One-liner exploits per finding

3. **Workflow Automation**
   - Scan → Parse → Report → Next target
   - Resume/parallel scanning
   - Credential brute-force chaining

4. **UI/UX**
   - TUI (text UI) with progress bars
   - Web dashboard option
   - Slack/Discord notifications
