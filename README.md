# CSRF Vulnerability Lab Project

**Team Members:**
- Member 1 (Setup & GitHub) - [Your Name]
- Member 2 (Setup & GitHub) - [Teammate Name]
- Member 3 (Exercise 1)
- Member 4 (Exercise 2)
- Member 5 (Exercise 3)

## Project Overview

This project demonstrates Cross-Site Request Forgery (CSRF) vulnerabilities using Google Gruyere, an intentionally vulnerable web application. We will identify, exploit, and mitigate CSRF vulnerabilities using Burp Suite.

### Objectives
1. ✅ Understand CSRF attack mechanics
2. ✅ Identify CSRF vulnerabilities in web applications
3. ✅ Exploit CSRF vulnerabilities ethically
4. ✅ Implement CSRF mitigation strategies

## Quick Start (5 Minutes)

### Prerequisites
- Python 2.7 installed
- Burp Suite Community Edition installed
- Firefox or Chrome browser

### Installation

**Linux/Mac:**
```bash
# Clone repository
git clone [your-repo-url]
cd csrf-lab-project

# Install Gruyere
chmod +x setup/install-gruyere.sh
./setup/install-gruyere.sh

# Start lab environment
chmod +x scripts/start-lab.sh
./scripts/start-lab.sh
```

**Windows:**
```batch
# Clone repository
git clone [your-repo-url]
cd csrf-lab-project

# Install Gruyere
setup\install-gruyere.bat

# Start lab
scripts\start-lab.bat
```

### Access Points
- **Gruyere Application:** http://localhost:8008
- **Burp Suite Proxy:** 127.0.0.1:8080

## Project Structure

```
├── setup/              # Installation scripts and guides
├── exercises/          # Lab exercises (1, 2, 3)
├── scripts/            # Automation tools
├── findings/           # Team discoveries and notes
├── docs/               # Educational materials
└── report/             # Final deliverables
```

## Exercises

### Exercise 1: Identifying CSRF Vulnerabilities
**Responsible:** Member 3  
**Documentation:** `exercises/exercise1-identifying-csrf/`

**Objectives:**
- Map Gruyere application functionality
- Use Burp Suite to intercept requests
- Identify forms without CSRF protection
- Document vulnerable endpoints

**Key Tasks:**
- [ ] Create Gruyere account
- [ ] Capture snippet creation request in Burp
- [ ] Analyze request for CSRF tokens
- [ ] Run automated vulnerability scanner
- [ ] Document findings

**Tools:**
- `scripts/test-csrf-vuln.py` - Automated scanner

### Exercise 2: Exploiting CSRF Vulnerabilities
**Responsible:** Member 4  
**Documentation:** `exercises/exercise2-exploiting-csrf/`

**Objectives:**
- Create CSRF exploit HTML pages
- Test exploits in controlled environment
- Demonstrate successful attacks
- Document exploitation process

**Key Tasks:**
- [ ] Generate CSRF PoC using scripts
- [ ] Test POST-based CSRF attack
- [ ] Test GET-based CSRF attack
- [ ] Capture attack success screenshots
- [ ] Document attack vectors

**Tools:**
- `scripts/generate-csrf-poc.py` - PoC generator
- Pre-made exploits in `exercises/exercise2-exploiting-csrf/`

### Exercise 3: Mitigating CSRF Vulnerabilities
**Responsible:** Member 5  
**Documentation:** `exercises/exercise3-mitigation/`

**Objectives:**
- Research CSRF mitigation techniques
- Propose fixes for Gruyere vulnerabilities
- Test mitigation effectiveness
- Document best practices

**Key Tasks:**
- [ ] Research CSRF tokens implementation
- [ ] Study SameSite cookie attribute
- [ ] Document referer header validation
- [ ] Create before/after comparison
- [ ] Recommend security measures

## Tools & Scripts

### Automated Vulnerability Scanner
```bash
python scripts/test-csrf-vuln.py http://localhost:8008
```
Scans Gruyere for CSRF vulnerabilities.

### CSRF PoC Generator
```bash
# Generate POST-based exploit
python scripts/generate-csrf-poc.py \
  http://localhost:8008/savesnippet.gtl \
  --params snippet="Hacked!" \
  --output exploit.html

# Generate GET-based exploit
python scripts/generate-csrf-poc.py \
  http://localhost:8008/deletelink?id=123 \
  --method GET \
  --output delete-exploit.html
```

## Using Burp Suite

### Setup Browser Proxy
1. **Firefox:** Settings → Network Settings → Manual Proxy
   - HTTP Proxy: `127.0.0.1`
   - Port: `8080`
   - ✅ Use this proxy for HTTPS

2. **Or use FoxyProxy extension** (recommended)

### Intercept Requests
1. Open Burp Suite
2. Go to Proxy → Intercept
3. Click "Intercept is on"
4. Perform action in Gruyere
5. View captured request in Burp
6. Right-click → "Do intercept" → "Response to this request"

### Analyze HTTP History
- Proxy → HTTP History
- Look for POST requests without CSRF tokens
- Right-click → "Send to Repeater" for testing

## Team Workflow

### For Setup Team (Member 1 & 2)
1. ✅ Install and test Gruyere + Burp Suite
2. ✅ Create detailed setup documentation
3. ✅ Test all automation scripts
4. ✅ Help other members with installation
5. ✅ Maintain GitHub repository
6. ✅ Merge pull requests