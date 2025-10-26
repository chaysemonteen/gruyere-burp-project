#!/usr/bin/env python
"""
CSRF Vulnerability Scanner for Google Gruyere
Identifies forms and requests vulnerable to CSRF attacks
"""

import urllib2
import re
import sys

def scan_csrf_vulnerabilities(base_url):
    """
    Scan Gruyere for CSRF vulnerabilities
    """
    print("=" * 60)
    print("CSRF Vulnerability Scanner")
    print("=" * 60)
    print("Target: %s" % base_url)
    print("")
    
    vulnerabilities = []
    
    # Test endpoints to check
    endpoints = [
        '/newsnippet.gtl',      # Create snippet
        '/savesnippet.gtl',     # Save snippet
        '/snippets.gtl',        # View snippets
        '/deletelink',          # Delete operations
    ]
    
    print("Scanning endpoints...")
    print("")
    
    for endpoint in endpoints:
        url = base_url + endpoint
        print("Checking: %s" % endpoint)
        
        try:
            response = urllib2.urlopen(url)
            html = response.read()
            
            # Check for forms
            forms = re.findall(r'<form[^>]*>(.*?)</form>', html, re.DOTALL | re.IGNORECASE)
            
            for form_content in forms:
                # Check for CSRF token
                has_csrf_token = bool(re.search(r'csrf|token|_token', form_content, re.IGNORECASE))
                
                # Check method
                method_match = re.search(r'method=["\'](\w+)["\']', form_content, re.IGNORECASE)
                method = method_match.group(1) if method_match else "GET"
                
                if not has_csrf_token:
                    vuln = {
                        'endpoint': endpoint,
                        'method': method,
                        'vulnerability': 'No CSRF token found',
                        'severity': 'HIGH'
                    }
                    vulnerabilities.append(vuln)
                    print("  [!] VULNERABLE - No CSRF protection")
                else:
                    print("  [+] Protected - CSRF token present")
            
            # Check for state-changing GET requests
            if any(action in endpoint.lower() for action in ['delete', 'save', 'new', 'update']):
                print("  [!] WARNING - State-changing operation on GET")
                vulnerabilities.append({
                    'endpoint': endpoint,
                    'method': 'GET',
                    'vulnerability': 'State-changing GET request',
                    'severity': 'MEDIUM'
                })
        
        except urllib2.HTTPError as e:
            print("  [-] HTTP Error %d" % e.code)
        except Exception as e:
            print("  [-] Error: %s" % str(e))
        
        print("")
    
    # Print summary
    print("=" * 60)
    print("SCAN SUMMARY")
    print("=" * 60)
    print("Total vulnerabilities found: %d" % len(vulnerabilities))
    print("")
    
    if vulnerabilities:
        print("VULNERABILITIES:")
        print("")
        for i, vuln in enumerate(vulnerabilities, 1):
            print("%d. %s" % (i, vuln['endpoint']))
            print("   Method: %s" % vuln['method'])
            print("   Issue: %s" % vuln['vulnerability'])
            print("   Severity: %s" % vuln['severity'])
            print("")
    else:
        print("No CSRF vulnerabilities detected.")
    
    print("=" * 60)
    
    return vulnerabilities

def main():
    if len(sys.argv) > 1:
        base_url = sys.argv[1].rstrip('/')
    else:
        base_url = "http://localhost:8008"
    
    try:
        vulnerabilities = scan_csrf_vulnerabilities(base_url)
        
        # Exit with appropriate code
        sys.exit(0 if not vulnerabilities else 1)
        
    except Exception as e:
        print("Error: %s" % str(e))
        sys.exit(2)

if __name__ == "__main__":
    main()