# Gruyere + Burp PoC Project — v1-final

## Overview
Reproducible assessment of Google Gruyere with Burp Suite. Deliverables by Day 7: working Gruyere + Burp environment, vuln_inventory.csv, 3–4 CSRF PoCs, mitigations for 2 endpoints, report.pdf, slides, evidence, repo tagged `v1-final`.

## Team & Roles
- **Person A (Repo owner / Coordinator)** — Repo skeleton, coordination, final packaging
- Person B — Environment & Burp config
- Person C — Recon & vuln_inventory
- Person D — PoC development & evidence
- Person E — Mitigations & final report

## Quick workflow
1. Create a feature branch: `feature/<name>-<task>`
2. Open PR -> assign reviewer -> label with `dayN` and `poc`/`mitigation`/`docs`
3. Merge after reviewer approval
4. Person A tags `v1-final` and creates Release

## Deliverable Checklist (Day 7)
- [ ] Gruyere running and reachable
- [ ] Burp project export in `setup/burp_project/`
- [ ] `vuln_inventory.csv` (≥5 endpoints)
- [ ] `pocs/` (3–4 PoCs) with README
- [ ] `mitigations/` with patches/proxy rules
- [ ] `docs/report.pdf`, `slides/presentation.pdf`
- [ ] evidence/ with screenshots/GIFs
- [ ] Release tagged `v1-final`
