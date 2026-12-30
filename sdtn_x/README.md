# SDTn-X – Smart Digital Campus

> **Tagline:** *Your College. Your Academics. Your Digital World.*

SDTn-X is a secure, role-based College Management & Student Information Platform for **Android**, **Responsive Web**, **Faculty Portal**, and **Admin Dashboard**, powered by **Flutter**, **Python FastAPI**, and **PostgreSQL**.

## Directory Structure

```text
sdtn_x/
├── frontend/
│   ├── lib/
│   │   ├── core/
│   │   ├── models/
│   │   ├── services/
│   │   ├── providers/
│   │   ├── widgets/
│   │   └── screens/
│   │       ├── splash/
│   │       ├── authentication/
│   │       ├── student/
│   │       ├── faculty/
│   │       ├── admin/
│   │       ├── attendance/
│   │       ├── question_bank/
│   │       ├── syllabus/
│   │       ├── results/
│   │       ├── profile/
│   │       ├── timetable/
│   │       └── notifications/
│   ├── test/
│   └── pubspec.yaml
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── models/
│   │   ├── schemas/
│   │   ├── services/
│   │   ├── core/
│   │   ├── database/
│   │   ├── middleware/
│   │   └── main.py
│   ├── tests/
│   ├── .env.example
│   └── requirements.txt
├── database/
│   ├── schema.sql
│   └── migrations/
├── documentation/
│   └── ARCHITECTURE.md
├── docker-compose.yml
└── README.md
```

## Quick Start (Phase 1)

### 1. Start PostgreSQL
```bash
docker compose up -d db
```

### 2. Start Backend API
```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\Activate.ps1
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
uvicorn app.main:app --reload --port 8000
```

### 3. Run Backend Tests
```bash
cd backend
pytest -v
```

### 4. Start Flutter App (Web / Android)
```bash
cd frontend
flutter create --platforms=android,web .
flutter pub get
flutter run -d chrome
```
