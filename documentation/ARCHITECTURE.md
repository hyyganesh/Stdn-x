# SDTn-X Architecture Documentation

## System Overview
SDTn-X uses a shared **FastAPI** backend and **PostgreSQL** database serving:
- **Android Mobile App** (Flutter)
- **Responsive Web App** (Flutter Web)
- **Faculty Portal** (Role-gated routes in Flutter)
- **Administration Dashboard** (Role-gated routes in Flutter)

## Security Boundaries
- College-approved account registration only (`ALLOWED_COLLEGE_DOMAIN` or admin-provisioned accounts).
- Role-Based Access Control (RBAC) across `student`, `faculty`, and `admin` roles.
- Students can only access their own academic, attendance, and result records.
- Faculty can only mark attendance and internal marks for assigned subjects/classes.
- Official result publication and master academic structure changes require `admin` role and emit `audit_logs`.
