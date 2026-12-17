# Jan Sahayak — Offline Civic Legal-Aid Terminal Prototype

> **Pre-consultation legal literacy & zero-internet voice terminal for rural citizens and legal aid clinics.**

Jan Sahayak is an offline-first civic AI prototype and open hardware blueprint built to prepare non-literate citizens **before** they walk into a government office or legal aid clinic. Instead of entering consultations carrying raw distress alone, a citizen speaks aloud in Hindi, Maithili, Bhojpuri, or Surjapuri and walks away with a clear **80mm bilingual printed checklist** listing lawyer-audited schemes, exact statutory rupee entitlements, missing documents, and free legal-aid helplines (`15100`).

---

## Live Interactive Prototypes

| Surface | Path | Environment &amp; Scope |
| --- | --- | --- |
| **Showcase Portal** | `/` (`index.html`) | Online product demonstration, human impact story, privacy &amp; safety boundaries |
| **Legal Aid Kiosk Simulator** | `/kiosk-web/` | **Interactive browser simulation — not connected to physical Jetson hardware** |
| **3D Hardware &amp; X-Ray BOM Studio** | `/hardware/` | Interactive stepped enclosure explorer (`194 × 272 × 22 mm` front bezel + `66 mm` rear pod) |
| **Parametric Enclosure CAD** | `/hardware/jan_sahayak_7inch_enclosure.scad` | 2-part OpenSCAD 3D-printable shell (`CERN-OHL-P-2.0`) |

---

## Verified Edge Benchmarks, Validation &amp; Safeguards

- **Edge vs. Simulator Boundary:** Online Vercel pages host the product showcase and simulated interaction; offline execution (`0` outbound network bytes, `1–2s` per turn) runs on the **Jetson Orin Nano 8GB** prototype (`25 W`, `73%` of `7.4 GB` RAM). Field validation in Purnia is planned for the January pilot.
- **Deterministic Entitlement Mapping:** **149 entitlements mapped** across `49` handbook chapters, **1,213 normalized eligibility rules**, and **67 entries reviewed twice by lawyers** (`57` automated engine tests passing with zero LLM-fabricated rupee figures).
- **Technical Privacy Pipeline (Volatile RAM):** Audio and optional document scanning (`IMX179 AF`, user may decline scanning anytime) are processed in volatile RAM, Aadhaar digits are masked, and raw frames are wiped immediately with zero persistent logs. *(Technical privacy controls by architecture; separate from formal DPDP legal compliance certification.)*
- **Emergency &amp; Legal Disclaimer:** Printed checklists are **preliminary information, not legal advice or a formal eligibility determination**. Active danger or violence routes immediately to **112** (Emergency), **181** (Women Helpline), and **15100** (NALSA Free Legal Aid) alongside a human Legal Aid Fellow.
- **Upgraded Portrait Industrial Spec (`v2`):**
  - Display: **Waveshare 7" HDMI IPS** in portrait (`600×1024`, `164.9 × 107 × 8 mm`) via Jetson `DP → HDMI`
  - Optics: Top-brow **IMX179 8MP Autofocus** pinhole camera
  - Output: Flush **80mm OEM Thermal Receipt Printer** (`114 × 58 mm` aperture) for readable checklist slips
  - Control: Milled concave terracotta push-to-talk dome (**GP167**) + down-firing acoustic reveal

---

## Technical Documentation Roadmap (For Reviewers &amp; Civic Reproducers)

- System architecture &amp; edge runtime diagram (Jetson Orin Nano + IndicConformer + deterministic matcher)
- Hardware BOM with approximate unit costs &amp; enclosure assembly notes
- Jetson installation steps, ASR evaluation methodology/datasets (`10.9%` Hindi WER), and legal rule schema review status (`149 / 1,213 / 67`)
- Threat model, privacy boundary verification, and January Purnia pilot evaluation protocol

---

## Recognition & Groundwork

- Reached the **BHASHINI VYOMA 2026 Grand Finale** (September 2026) with live edge hardware.
- Built alongside **Janman People's Foundation** field operations in **Purnia, Bihar** (since 2020): `6` mobilisers across `12` settlements (`549` household baselines surveyed), `227` court cases filed (`2024–2026`), `186` paralegals trained, and `400` document supports completed.

---

## Running Locally

```bash
python -m http.server 8423
# Open http://localhost:8423/ in your browser
```

---

## Licensing

- **Software & Prototype UI:** [MIT License](./LICENSE)
- **Hardware Enclosure CAD (`.scad`):** CERN Open Hardware Licence v2 – Permissive (`CERN-OHL-P-2.0`)
- **Statutory Rules Schema & Dialect Evaluations:** `CC-BY-4.0`
