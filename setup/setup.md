# setup/setup.md

## Requirements
- Ubuntu 22.04 or Windows 10+
- Python 3.8+ (for Gruyere)
- Burp Suite (Community or Pro)
- Git and GitHub CLI (gh)
- Browser configured to proxy to Burp

## Google Gruyere (local)
1. git clone https://github.com/google/gruyere
2. cd gruyere
3. python3 server.py
4. Access at http://<your-vm-ip>:8008/

Take screenshots and save to setup/screenshots/

## Burp
1. Start Burp, set browser proxy to 127.0.0.1:8080
2. Browse Gruyere and capture login and state-changing flows
3. Save Burp project to setup/burp_project/
4. Export request logs to evidence/ as .txt or .xml
