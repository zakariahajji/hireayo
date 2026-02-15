# HireAyo - Conversational AI Recruiter

**"The AI that handles the hiring headache."**

## Vision
HireAyo is a Conversational AI Recruiter (SaaS) designed to sit on company career pages. It engages with candidates, answers their questions, screens resumes instantly, and eventually schedules interviews 24/7.

## Architecture
The project is divided into three main components:
- **Frontend (`/frontend`)**: A Next.js application providing the SaaS dashboard for recruiters and the chat widget for candidates.
- **Backend (`/backend`)**: A FastAPI Python service handling user management, billing, and API orchestration.
- **Agent (`/agent`)**: The core AI logic built with **Google Agent Development Kit (ADK)**. It features atomic blocks for:
    - Conversational Engagement (Luring candidates)
    - Resume Screening (CV Parsing & Matching)
    - Scheduling (Availability checks)

## Tech Stack
- **Frontend**: Next.js, React, Tailwind CSS
- **Backend**: Python, FastAPI, uv
- **AI**: Google ADK, Gemini Models

## Getting Started

### Prerequisites
- Docker & Docker Compose
- Node.js & npm (for local frontend dev)
- Python 3.11+ & uv (for local backend/agent dev)

### Quick Start (Docker)
1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd hireayo
   ```

2. **Setup Environment Variables:**
   ```bash
   cp frontend/.env.example frontend/.env.local
   cp backend/.env.example backend/.env
   ```

3. **Run with Docker Compose:**
   ```bash
   make dev
   # OR
   docker-compose up --build
   ```
   - Frontend: http://localhost:3000
   - Backend Docs: http://localhost:8000/docs

### Local Development w/o Docker
You can run services individually using the `Makefile` or manual commands.

**Frontend:**
```bash
cd frontend
npm install
npm run dev
```

**Backend:**
```bash
cd backend
uv sync
uv run uvicorn main:app --reload
```

**Linting & Formatting:**
```bash
make lint
make format
```

## Troubleshooting
### Docker Build on Apple Silicon
If you encounter `lightningcss` errors related to `musl` vs `glibc`:
- The `frontend/Dockerfile` includes a patch to force `glibc` detection for `lightningcss`.
- Ensure you are using `node:20-slim` (Debian) base image, not Alpine.
