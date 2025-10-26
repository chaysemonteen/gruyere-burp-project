# Quick Setup Guide - CSRF Lab

Get up and running in 10 minutes!

---

## Prerequisites Checklist

Before starting, ensure you have:

- [ ] **Python 2.7** installed
  - Check: `python --version` or `python2 --version`
  - Download: https://www.python.org/downloads/release/python-2718/
  
- [ ] **Burp Suite Community Edition** installed
  - Download: https://portswigger.net/burp/communitydownload
  
- [ ] **Firefox** browser (recommended)
  - Download: https://www.mozilla.org/firefox/
  
- [ ] **Git** installed (for cloning repository)
  - Check: `git --version`
  - Download: https://git-scm.com/downloads

---

## Step 1: Clone Repository (1 minute)

```bash
git clone [your-repo-url]
cd csrf-lab-project
```

---

## Step 2: Install Google Gruyere (2 minutes)

### Linux/Mac:

```bash
chmod +x setup/install-gruyere.sh
./setup/install-gruyere.sh
```

### Windows:

```batch
setup\install-gruyere.bat
```

**Expected Output:**
```
✅ Download complete
✅ Extraction complete
✅ Setup Complete!
```

**Verify Installation:**
```bash
cd ~/csrf-lab/gruyere
python2 gruyere.py
```

Open browser to: http://localhost:8008  
You should see Gruyere homepage.  
Press `Ctrl+C` to stop.

---

## Step 3: Setup Burp Suite (3 minutes)

### A. Launch Burp Suite

1. Open Burp Suite application
2. Select "Temporary project" → Next
3. "Use Burp defaults" → Start Burp
4. Wait for interface to load

### B. Verify Proxy Listener

1. Go to **Proxy** tab → **Options**
2. Check "Proxy Listeners" shows: `127.0.0.1:8080` ✅
3. Go to **Proxy** tab → **Intercept**
4. Ensure button says "Intercept is **off**"

---

## Step 4: Configure Firefox (4 minutes)

### Option A: FoxyProxy (Recommended)

1. **Install FoxyProxy:**
   - Visit: https://addons.mozilla.org/firefox/addon/foxyproxy-standard/
   - Click "Add to Firefox"

2. **Configure:**
   - Click FoxyProxy icon → Options
   - Click "Proxies" → "Add New Proxy"
   - Title: `Burp Suite`
   - IP: `127.0.0.1`
   - Port: `8080`
   - Save

3. **Enable:**
   - Click FoxyProxy icon
   - Select "Burp Suite"

### Option B: Manual (Simpler but less flexible)

1. Firefox Settings → Network Settings
2. Manual proxy configuration
3. HTTP Proxy: `127.0.0.1`, Port: `8080`
4. ✅ Also use this proxy for HTTPS
5. OK

**Detailed guide:** `setup/firefox-proxy-setup.md`

---

## Step 5: Install Burp CA Certificate (2 minutes)

**Required for HTTPS interception!**

1. **With proxy enabled**, visit: http://burp
2. Click "CA Certificate" → Save `cacert.der`
3. Firefox Settings → Privacy & Security
4. Certificates → View Certificates
5. Authorities tab → Import
6. Select `cacert.der`
7. ✅ Trust this CA to identify websites
8. OK

**Detailed guide:** `setup/burp-config.md`

---

## Step 6: Verify Everything Works (2 minutes)

### Test 1: Start Gruyere

```bash
cd ~/csrf-lab/gruyere
python2 gruyere.py
```

Or use quick-start script:
```bash
./scripts/start-lab.sh        # Linux/Mac
scripts\start-lab.bat         # Windows
```

### Test 2: Access Through Burp

1. **Ensure Burp is running**
2. **Enable Firefox proxy** (FoxyProxy → Burp Suite)
3. **Open:** http://localhost:8008
4. **Check Burp:**
   - Proxy → HTTP history
   - Should show requests to localhost:8008

### Test 3: Create Gruyere Account

1. In Gruyere, click "Sign in"
2. Username: `testuser`
3. Password: `password123`
4. Click "Sign in"
5. **Check Burp** for login request

**Success! You're ready to start the exercises.**

---

## Quick Start Commands

### Start Everything:

```bash
# Terminal 1: Start Gruyere
cd ~/csrf-lab/gruyere
python2 gruyere.py

# Terminal 2: Start Burp (or launch via GUI)
# Open Burp Suite application

# Browser: Enable FoxyProxy → Burp Suite
# Open: http://localhost:8008
```

### Run Vulnerability Scanner:

```bash
python scripts/test-csrf-vuln.py http://localhost:8008
```

### Generate CSRF Exploit:

```bash
python scripts/generate-csrf-poc.py \
  http://localhost:8008/savesnippet.gtl \
  --params snippet="Test" \
  --output exploit.html
```

---

## Troubleshooting

### Gruyere won't start

**Error:** `Address already in use`
```bash
# Check what's using port 8008
netstat -ano | grep 8008    # Linux/Mac
netstat -ano | findstr 8008  # Windows

# Kill the process or use different port
python gruyere.py --port 8009
```

**Error:** `Python not found`
```bash
# Install Python 2.7
# Or try: python2 gruyere.py
```

### Can't access http://burp

**Solution:**
1. Verify Burp Suite is running
2. Check proxy is enabled in browser
3. Verify proxy settings: 127.0.0.1:8080
4. Try accessing http://localhost:8008 first

### Certificate warnings on HTTPS

**Solution:**
1. Re-import Burp CA certificate
2. Restart Firefox completely
3. Clear browser cache
4. Check certificate is in "Authorities" tab

### No requests in Burp History

**Solution:**
1. Check "Intercept is **off**" (not on)
2. Verify proxy is enabled (FoxyProxy)
3. Clear history and try again
4. Check Burp's proxy listener is running

### Browser is very slow

**Solution:**
1. Turn Burp intercept **OFF**
2. Clear Burp's proxy history
3. Only enable intercept when testing
4. Disable proxy when not using Burp

---

## File Structure Reference

```
csrf-lab-project/
├── setup/
│   ├── install-gruyere.sh      ← Run this first
│   ├── install-gruyere.bat     ← Windows version
│   ├── burp-config.md          ← Detailed Burp guide
│   └── firefox-proxy-setup.md  ← Proxy setup guide
│
├── scripts/
│   ├── start-lab.sh            ← Quick start
│   ├── test-csrf-vuln.py       ← Vulnerability scanner
│   └── generate-csrf-poc.py    ← Exploit generator
│
├── exercises/
│   ├── exercise1-identifying-csrf/
│   ├── exercise2-exploiting-csrf/
│   └── exercise3-mitigation/
│
└── README.md                   ← Main documentation
```

---

## Next Steps

✅ Environment setup complete  
✅ Gruyere running  
✅ Burp Suite configured  
✅ Browser proxy working  

**Now proceed to:**

1. **Exercise 1:** Identifying CSRF Vulnerabilities
   - File: `exercises/exercise1-identifying-csrf/README.md`
   - Responsible: Member 3

2. **Exercise 2:** Exploiting CSRF Vulnerabilities
   - File: `exercises/exercise2-exploiting-csrf/README.md`
   - Responsible: Member 4

3. **Exercise 3:** Mitigation Strategies
   - File: `exercises/exercise3-mitigation/README.md`
   - Responsible: Member 5

---

## Getting Help

- **Setup issues:** Contact setup team (Member 1 & 2)
- **Exercise questions:** Check exercise README files
- **Burp problems:** See `setup/burp-config.md`
- **General questions:** Check `docs/` folder

## Resources

- **Main README:** `README.md`
- **Burp Guide:** `setup/burp-config.md`
- **Proxy Setup:** `setup/firefox-proxy-setup.md`
- **Gruyere:** https://google-gruyere.appspot.com/
- **Burp Docs:** https://portswigger.net/burp/documentation

---

**Setup complete! Happy security testing! ���**
