# Burp Suite Configuration Guide

## Installation

### Download Burp Suite Community Edition

1. Visit: https://portswigger.net/burp/communitydownload
2. Select your operating system (Windows/Mac/Linux)
3. Download and run the installer
4. Follow installation wizard with default settings

### System Requirements
- Java 8 or later (usually included with installer)
- 2GB RAM minimum
- 500MB disk space

---

## Initial Setup

### 1. First Launch

```
1. Launch Burp Suite
2. Select "Temporary project" (Community Edition limitation)
3. Click "Next"
4. Select "Use Burp defaults"
5. Click "Start Burp"
```

### 2. Interface Overview

When Burp opens, you'll see several tabs:
- **Dashboard** - Overview and task status
- **Target** - Site map of visited URLs
- **Proxy** - Intercept and modify HTTP requests
- **Intruder** - Automated attack tool (limited in Community)
- **Repeater** - Manual request modification and replay
- **Decoder** - Encode/decode data
- **Comparer** - Compare responses

---

## Configure Proxy

### Burp Proxy Settings

By default, Burp listens on `127.0.0.1:8080`

**To verify:**
1. Go to **Proxy** tab → **Options**
2. Check "Proxy Listeners" section
3. Should show: `127.0.0.1:8080` - Running ✅

**If not configured:**
1. Click "Add"
2. Bind to port: `8080`
3. Bind to address: `127.0.0.1` (localhost only)
4. Click "OK"

### Intercept Settings

**Turn OFF intercept initially:**
1. Go to **Proxy** tab → **Intercept**
2. Button should say "Intercept is off"
3. If it says "Intercept is on", click it to turn OFF

> **Note:** Keep intercept OFF while browsing normally. Turn it ON only when you want to modify requests.

---

## Browser Configuration

### Option 1: Firefox (Recommended)

#### Manual Proxy Setup
1. Open Firefox
2. Go to **Settings** (☰ menu → Settings)
3. Scroll to **Network Settings** → Click "Settings..."
4. Select **Manual proxy configuration**
5. HTTP Proxy: `127.0.0.1`
6. Port: `8080`
7. ✅ Check "Also use this proxy for HTTPS"
8. ✅ Check "Use this proxy for FTP"
9. Click "OK"

#### Using FoxyProxy Extension (Better!)
1. Install FoxyProxy Standard extension
2. Click FoxyProxy icon → **Options**
3. Click "Add New Proxy"
4. **Title:** Burp Suite
5. **Proxy Type:** HTTP
6. **IP address:** 127.0.0.1
7. **Port:** 8080
8. Click "Save"
9. Click FoxyProxy icon → Select "Burp Suite"

**Benefits:**
- Quick toggle on/off
- Can switch between proxies easily
- Won't affect other browsers

### Option 2: Chrome/Chromium

Chrome uses system proxy settings. Best practice:
1. Install SwitchyOmega extension
2. Create new profile: "Burp"
3. Protocol: HTTP
4. Server: 127.0.0.1
5. Port: 8080
6. Click extension icon to enable/disable

---

## Install Burp CA Certificate

**Why needed:** To intercept HTTPS traffic without certificate errors.

### Steps:

1. **Ensure browser is configured to use Burp proxy**

2. **Access Burp's certificate page:**
   - Open browser (with proxy enabled)
   - Navigate to: `http://burp`
   - You should see "Burp Suite Community Edition" page

3. **Download certificate:**
   - Click "CA Certificate" button
   - Save file: `cacert.der`

### Firefox Certificate Import

1. Firefox Settings → **Privacy & Security**
2. Scroll to **Certificates** → Click "View Certificates..."
3. Go to **Authorities** tab
4. Click "Import..."
5. Select downloaded `cacert.der`
6. ✅ Check "Trust this CA to identify websites"
7. Click "OK"

### Chrome Certificate Import

**Windows:**
1. Chrome Settings → **Privacy and security** → **Security**
2. Click "Manage certificates"
3. Go to **Trusted Root Certification Authorities** tab
4. Click "Import..."
5. Browse to `cacert.der`
6. Follow wizard, place in "Trusted Root Certification Authorities"

**Mac:**
1. Open Keychain Access
2. File → Import Items
3. Select `cacert.der`
4. Double-click the imported certificate
5. Expand "Trust"
6. Set "When using this certificate" to "Always Trust"

**Linux:**
```bash
# Convert to PEM format
openssl x509 -inform DER -in cacert.der -out burp-ca.crt

# Import (method varies by distro)
sudo cp burp-ca.crt /usr/local/share/ca-certificates/
sudo update-ca-certificates
```

---

## Verify Setup

### Test 1: Check Proxy Connection

1. Ensure Burp is running
2. Browser proxy is configured
3. Visit: `http://example.com`
4. In Burp → **Proxy** tab → **HTTP history**
5. You should see the request to example.com

### Test 2: Test HTTPS

1. Visit: `https://google.com`
2. Should load without certificate warnings
3. Check Burp's HTTP history for the HTTPS request

### Test 3: Intercept Request

1. Go to Burp → **Proxy** → **Intercept**
2. Click "Intercept is on"
3. In browser, visit: `http://example.com`
4. Request should pause in Burp
5. You should see the raw HTTP request
6. Click "Forward" to send it
7. Turn intercept back OFF

---

## Using Burp with Gruyere

### Basic Workflow

1. **Start Gruyere:** `python gruyere.py` (runs on port 8008)
2. **Start Burp Suite:** Launch application
3. **Configure browser proxy:** Use FoxyProxy to enable Burp proxy
4. **Access Gruyere:** `http://localhost:8008`
5. **View traffic:** Burp → Proxy → HTTP history

### Capturing Requests

**Passive mode (Intercept OFF):**
- All requests are logged in HTTP history
- Nothing blocks the browser
- Review requests after performing actions

**Active mode (Intercept ON):**
- Each request pauses for inspection
- Can modify request before sending
- Can drop requests entirely
- Useful for testing parameter manipulation

### Analyzing CSRF Vulnerabilities

**In HTTP History, look for:**

1. **POST requests** to state-changing actions:
   - Creating snippets
   - Deleting content
   - Updating profiles
   - Administrative actions

2. **Check for CSRF tokens:**
   - Look in request body (POST data)
   - Look in request headers
   - Common names: `csrf_token`, `_token`, `authenticity_token`

3. **Check for protections:**
   - Custom headers (X-CSRF-Token)
   - Referer header validation
   - SameSite cookie attribute

**Example - Vulnerable Request:**
```http
POST /savesnippet.gtl HTTP/1.1
Host: localhost:8008
Cookie: GRUYERE=12345|author

snippet=Hello+World&action=Save
```
❌ **No CSRF token present** - Vulnerable!

**Example - Protected Request:**
```http
POST /savesnippet.gtl HTTP/1.1
Host: localhost:8008
Cookie: GRUYERE=12345|author

csrf_token=abc123def456&snippet=Hello+World&action=Save
```
✅ **CSRF token present** - Protected!

---

## Common Issues

### Issue: Burp won't start
**Solution:** 
- Check if Java is installed: `java -version`
- Try running as administrator
- Check if port 8080 is already in use

### Issue: Can't connect to http://burp
**Solution:**
- Verify proxy is configured correctly (127.0.0.1:8080)
- Check Burp's proxy listener is running
- Try disabling antivirus temporarily

### Issue: Certificate errors on HTTPS sites
**Solution:**
- Verify CA certificate is installed correctly
- Check certificate is trusted in browser
- Restart browser after importing certificate

### Issue: Gruyere not appearing in HTTP history
**Solution:**
- Verify browser proxy is enabled
- Check you're accessing http://localhost:8008 (not 127.0.0.1)
- Clear Burp's proxy history and try again
- Ensure Burp's proxy listener is running

### Issue: Browser too slow with Burp
**Solution:**
- Keep intercept OFF when not actively testing
- Clear proxy history periodically
- Close unused Burp tabs
- Disable unnecessary proxy listeners

---

## Tips & Best Practices

### Workflow Tips

1. **Use FoxyProxy** for quick proxy toggle
2. **Keep intercept OFF** by default - only enable when needed
3. **Use Repeater** for testing modified requests
4. **Save interesting requests** - Right-click → "Save item"
5. **Use filters** in HTTP history to reduce noise

### HTTP History Filters

Proxy → HTTP history → Filter bar:

- **Show only:** `localhost:8008` (to see only Gruyere traffic)
- **Hide:** `OPTIONS` requests (usually not interesting)
- **Show only:** `POST` requests (state-changing actions)

### Repeater Workflow

1. Find interesting request in HTTP history
2. Right-click → "Send to Repeater"
3. Go to **Repeater** tab
4. Modify request as needed
5. Click "Send"
6. Analyze response
7. Repeat as needed

### Keyboard Shortcuts

- `Ctrl+R` - Send to Repeater
- `Ctrl+I` - Send to Intruder
- `Ctrl+Shift+B` - Base64 encode
- `Ctrl+Shift+U` - URL encode

---

## Next Steps

✅ Burp Suite installed and configured  
✅ Browser proxy configured  
✅ CA certificate imported  
✅ Connection verified  

**Now you're ready to:**
1. Start analyzing Gruyere for CSRF vulnerabilities
2. Capture and modify HTTP requests
3. Test CSRF exploits
4. Document your findings

---

## Resources

- **Official Burp Documentation:** https://portswigger.net/burp/documentation
- **Web Security Academy:** https://portswigger.net/web-security
- **Burp Extensions:** https://portswigger.net/bappstore

For help, check: `docs/burp-suite-guide.md`