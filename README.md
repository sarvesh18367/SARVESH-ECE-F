# DisasterGuard AI

**Intelligent Disaster Assessment & Emergency Response System**

Built for the PromptWars × TechSpark challenge: a full-stack disaster command center combining React + Vite + Tailwind CSS, Python FastAPI, SQLite, Leaflet/OpenStreetMap, Recharts, OpenCV computer vision, and a modular YOLO-ready AI object detection interface.

---

## Key Capabilities

1. **Secure Authentication & RBAC (`Module 1`)**
   - Argon2 password hashing (`argon2-cffi`), JWT session tokens stored server-side (`user_sessions`) with revocation, sliding-window rate limiting + account lockout on failed logins, input sanitization, protected file serving, and audit logs.
   - Roles: `Administrator`, `Disaster Management Officer`, `Rescue Team Member`.
2. **Command Dashboard (`Module 2`)**
   - Live KPIs (affected areas, people detected, damaged buildings, vehicles, critical alerts, active rescue teams), severity donut & detection breakdown charts, and recent operational feed.
3. **Satellite & UAV Imagery Analysis (`Module 3`)**
   - Multipart upload validation (extension, MIME type, Pillow + OpenCV decode verification, 15 MB limit), EXIF GPS extraction, progress indicator, and interactive bounding-box overlays.
   - Modular `BaseObjectDetector` supporting `YOLODetectorAdapter` (configure `YOLO_MODEL_PATH` in `backend/.env`) or transparent `OpenCVSampleDetector` clearly marked as **Sample Simulation**.
4. **Georeferencing & Tactical Map (`Module 4`)**
   - Leaflet + OpenStreetMap with toggleable layers for affected zones, detected people, vehicles, buildings, roads, hospitals, shelters, and rescue teams.
   - Explicitly separates **Actual GPS** from **Demo Coords**.
5. **Damage Assessment (`Module 5`)**
   - Critical / High / Medium / Low severity classification, affected area, buildings, road accessibility, population impact, and Officer review/override workflow.
6. **Emergency Response Planning (`Module 6`)**
   - Advisory recommendations with nearby hospitals, shelters, accessible routes, suggested teams & supplies, and transparent rationale.
   - **Human-in-the-loop gate**: never auto-dispatches; requires explicit Officer or Administrator approval.
7. **Resource & Team Management (`Module 7`)**
   - Tracks rescue vehicles, medical kits, food, water, personnel, and equipment plus rescue team roster. Administrators can add, edit, and delete inventory.
8. **Report Generation (`Module 8`)**
   - Authenticated downloadable **PDF** dossier (ReportLab) and **CSV** data exports per disaster event.
9. **Security & Audit Console (`Module 9`)**
   - Administrator-only console for user provisioning, role permissions, active session revocation, failed login tracking, upload history, and audit logs.
10. **Multi-Temporal Analysis (`Module 10`)**
    - Before / During / After comparison timeline with OpenCV pixel & edge difference heatmap (`structural_change_pct`, `flood_expansion_pct`, `road_disruption_pct`).

---

## Seeded Demo Accounts (Local Development Only)

| Role | Username | Password |
|---|---|---|
| Administrator | `admin` | `Admin@1234!` |
| Disaster Management Officer | `officer` | `Officer@1234!` |
| Rescue Team Member | `rescue1` | `Rescue@1234!` |

---

## Installation & Running Locally

### 1. Backend (FastAPI + SQLite + OpenCV)

```bash
cd backend
python -m venv .venv
# Windows PowerShell:
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

> **Optional Real YOLO Integration:** Set `YOLO_MODEL_PATH=./models/your_weights.pt` in `backend/.env` and `pip install ultralytics`. When unset, the platform runs `OpenCVSampleDetector` and labels all detections as simulated.

### 2. Frontend (React + Vite + Tailwind CSS)

```bash
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173` in your browser. Vite proxies `/api/*` requests directly to `http://127.0.0.1:8000`.
