# Jan Sahayak — Offline Civic Legal-Aid Terminal Prototype

> **Pre-consultation legal literacy & zero-internet voice terminal for rural citizens and legal aid clinics.**

Jan Sahayak is an offline-first civic AI prototype and open hardware blueprint built to prepare non-literate citizens **before** they walk into a government office or legal aid clinic. Instead of entering consultations carrying raw distress alone, a citizen speaks aloud in Hindi, Maithili, Bhojpuri, or Surjapuri and walks away with a clear **80mm bilingual printed checklist** listing lawyer-audited schemes, exact statutory rupee entitlements, missing documents, and free legal-aid helplines (`15100`).

---

## Live Interactive Prototypes

| Surface | Path | Description |
| --- | --- | --- |
| **Showcase Portal** | `/` (`index.html`) | Project overview, privacy architecture, and launcher |
| **Legal Aid Kiosk UI & Voice Simulator** | `/kiosk-web/` | Full `7"` portrait hardware UI, 4-dialect scripts, voice playback, camera alignment OCR preview, and `80mm` thermal slip simulation |
| **3D Hardware & X-Ray BOM Studio** | `/hardware/` | Interactive stepped enclosure explorer (`194 × 272 × 22 mm` front bezel + `66 mm` rear pod) |
| **Parametric Enclosure CAD** | `/hardware/jan_sahayak_7inch_enclosure.scad` | 2-part OpenSCAD 3D-printable shell (`CERN-OHL-P-2.0`) |

---

## Verified Edge Architecture & Benchmarks

- **Zero-Internet Edge Compute:** Verified 100% offline on **Jetson Orin Nano 8GB** (`25 W`, `73%` of `7.4 GB` RAM, **`0` network bytes**), improving turn latency from `>10 min` to `1–2s`.
- **Open Speech & Deterministic Law Lock:** Hindi **IndicConformer (MIT)** ASR measured at **`10.9%` WER** paired with deterministic rule matching across **149 central and Bihar entitlements** (`49` handbook chapters, `1,213` normalized eligibility rules; `67` doubly reviewed by lawyers; `57` automated engine tests passing with zero LLM-fabricated rupee figures).
- **Ephemeral Privacy (DPDP Act 2023):** Optional autofocus document OCR (`IMX179 AF` / verified `3264×2448` test capture) parses name and age in volatile RAM, masks Aadhaar digits, and discards raw images immediately.
- **Upgraded Portrait Industrial Spec (`v2`):**
  - Display: **Waveshare 7" HDMI IPS** in portrait (`600×1024`, `164.9 × 107 × 8 mm`) via Jetson `DP → HDMI`
  - Optics: Top-brow **IMX179 8MP Autofocus** pinhole camera
  - Output: Flush **80mm OEM Thermal Receipt Printer** (`114 × 58 mm` aperture) for readable checklist slips
  - Control: Milled concave terracotta push-to-talk dome (**GP167**) + down-firing acoustic reveal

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
