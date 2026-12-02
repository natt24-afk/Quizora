# Quizora — FastAPI Backend

**Quizora** is an asynchronous, database-driven quiz and assessment backend built with **Python**, **FastAPI**, **SQLAlchemy (Async ORM)**, **Pydantic v2**, and **MariaDB**. It serves both web/API clients (Swagger UI / Postman) and the native Kotlin/Jetpack Compose **Quizora Android** application.

## Features

- **Role-Based Access Control (RBAC)**: Supports `admin`, `teacher`, and `student` roles with protected teacher endpoints.
- **Multi-Layer Auth & Security**:
  - Argon2 password hashing (`pwdlib`)
  - OAuth2 Password Login (`/api/v1/auth/login`) returning signed HS256 JWT tokens
  - HTTP-only cookie + database-backed sessions (`quizora_session` in `user_sessions`)
  - Separate `X-API-Key` protection (`/api/v1/auth/system-status`)
- **Full CRUD Modules**: Users, Categories, Quizzes, and Questions with nested multiple-choice options.
- **Transactional Quiz Engine**: Start attempts without answer leakage, submit answers atomically, auto-grade scores, enforce single-attempt completion (`409 Conflict`), and view history/breakdowns.
- **Teacher Analytics Dashboard**: Live totals for quizzes, students, passing rate percentage, and recent submissions.
- **Pagination, Search & Filtering**: Supported via reusable FastAPI dependencies (`Pagination`, `QuizFilters`).

## Project Structure

```text
QUIZORA/
├── app/
│   ├── core/            # Config settings, Argon2/JWT security, DI dependencies, exceptions
│   ├── database/        # Async MariaDB engine, Base model, session factory
│   ├── models/          # SQLAlchemy ORM models (8 tables)
│   ├── repositories/    # Async CRUD & transactional DB queries
│   ├── routers/         # Versioned /api/v1 REST endpoints
│   ├── schemas/         # Pydantic v2 request/response models
│   ├── services/        # Business logic, grading, and RBAC rules
│   └── main.py          # FastAPI entry point, middleware, exception handlers
├── database/
│   ├── quizora_db.sql   # MariaDB schema + sample records export
│   └── seed_*.py        # Database seed utilities
├── docs/
│   ├── ERD.md                     # Entity Relationship Diagram
│   └── TECHNICAL_DOCUMENTATION.md # Full system & API technical docs
├── tests/
│   └── test_api.py      # Automated API test suite (pytest)
├── .env.example         # Environment configuration template
└── requirements.txt     # Python dependencies
```

## Installation & Setup

### 1. Prerequisites
- Python 3.10+
- MariaDB Server (running on port `3306`)

### 2. Create Virtual Environment & Install Dependencies
```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

### 3. Configure Environment Variables
Copy `.env.example` to `.env` and fill in your MariaDB credentials and secrets:
```powershell
Copy-Item .env.example .env
```

Example `.env`:
```env
APP_NAME=Quizora
APP_ENV=development
APP_DEBUG=true
DATABASE_URL=mysql+asyncmy://root:your_password@localhost:3306/quizora_db
JWT_SECRET_KEY=replace_with_a_strong_random_secret_key
JWT_ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
API_KEY=replace_with_a_strong_api_key
```

### 4. Import MariaDB Schema & Sample Data
Import [`database/quizora_db.sql`](database/quizora_db.sql) into MariaDB:
```powershell
mariadb -u root -p < database/quizora_db.sql
```
*(Or use `mysql -u root -p < database/quizora_db.sql` / HeidiSQL / phpMyAdmin.)*

### 5. Run the Server
```powershell
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

- **Swagger UI**: http://127.0.0.1:8000/docs
- **ReDoc**: http://127.0.0.1:8000/redoc
- **Health Check**: http://127.0.0.1:8000/api/v1/ping

### 6. Run Tests
```powershell
pytest
```

## Documentation
- [Entity Relationship Diagram (ERD)](docs/ERD.md)
- [Technical Documentation](docs/TECHNICAL_DOCUMENTATION.md)
