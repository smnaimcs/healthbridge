# HealthBridge - Project Documentation

## Project Overview

**HealthBridge** is a comprehensive telemedicine platform designed to bridge the gap between patients and healthcare providers. The system facilitates remote consultations, digital prescriptions, and centralized health record management, making quality healthcare accessible from home.

### Current Status: Phase 1 Complete ✅
**Foundation & Setup Phase** successfully implemented - Development environment ready for core feature development.

---

## Architecture Overview

### Technology Stack
| Component | Technology | Purpose |
|-----------|------------|---------|
| **Frontend** | React.js 18 + TypeScript | Dynamic web application |
| **Backend** | Java Spring Boot 3.1 | Business logic & security |
| **Database** | PostgreSQL 13 + MongoDB 6 | Relational + unstructured data |
| **API Layer** | RESTful APIs | System communication |
| **Containerization** | Docker + Docker Compose | Development environment |
| **CI/CD** | GitHub Actions | Automated testing & deployment |

### System Architecture
```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   React Frontend│◄──►│ Spring Boot API  │◄──►│   PostgreSQL    │
│   (Port 3000)   │    │   (Port 8080)    │    │   (Port 5432)   │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                │
                                ▼
                        ┌─────────────────┐
                        │    MongoDB      │
                        │   (Port 27017)  │
                        └─────────────────┘
```

---

## Development Environment Setup

### Prerequisites
- **Java 17** or higher
- **Node.js 18** or higher
- **Docker** and **Docker Compose**
- **Git** for version control
- **PostgreSQL 13** (optional - Docker provided)

### Quick Start Guide

#### 1. Clone Repository
```bash
git clone https://github.com/your-org/healthbridge.git
cd healthbridge
```

#### 2. Environment Configuration
```bash
# Copy environment template
cp .env.example .env.development

# Edit with your configuration
nano .env.development
```

#### 3. Start Development Environment
```bash
# Using Docker Compose (Recommended)
docker-compose up -d

# Or start services individually
./scripts/start-dev.sh
```

#### 4. Verify Installation
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080/api
- **Database Admin**: http://localhost:8081 (PGAdmin)

---

## Project Structure

### Backend Structure (`/backend`)
```
src/main/java/com/healthbridge/
├── config/           # Spring configuration
├── controller/       # REST API endpoints
├── service/          # Business logic
├── repository/       # Data access layer
├── model/           # Data transfer objects
├── security/         # Authentication & authorization
└── exception/        # Error handling

src/main/resources/
├── application.yml          # Main configuration
├── application-dev.yml      # Development profile
├── application-test.yml     # Testing profile
└── db/migration/           # Database migrations
```

### Frontend Structure (`/frontend`)
```
src/
├── components/       # Reusable UI components
│   ├── common/      # Generic components
│   ├── auth/        # Authentication components
│   └── layout/      # Layout components
├── pages/           # Page components
├── services/        # API service layer
├── hooks/           # Custom React hooks
├── contexts/        # React contexts
├── utils/           # Utility functions
└── types/           # TypeScript definitions
```

### Key Configuration Files
| File | Purpose |
|------|---------|
| `docker-compose.yml` | Development environment setup |
| `.github/workflows/ci-cd.yml` | Automated testing pipeline |
| `backend/pom.xml` | Java dependencies management |
| `frontend/package.json` | Node.js dependencies |
| `frontend/vite.config.js` | Frontend build configuration |

---

## Database Schema

### Core Tables (PostgreSQL)

#### Users Table
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('PATIENT', 'DOCTOR', 'ADMIN')),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### User Profiles Table
```sql
CREATE TABLE user_profiles (
    id UUID PRIMARY KEY REFERENCES users(id),
    specialization VARCHAR(100),        -- Doctors only
    license_number VARCHAR(100),        -- Doctors only
    emergency_contact VARCHAR(100),     -- Patients only
    insurance_provider VARCHAR(100)     -- Patients only
);
```

#### Audit Logs Table
```sql
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## Security Implementation

### Authentication Flow
1. **JWT-based authentication**
2. **Role-based access control (RBAC)**
3. **CORS configuration for cross-origin requests**
4. **Password encryption using BCrypt**

### Security Endpoints
| Endpoint | Method | Access | Purpose |
|----------|--------|--------|---------|
| `/api/auth/login` | POST | Public | User authentication |
| `/api/auth/register` | POST | Public | User registration |
| `/api/auth/refresh` | POST | Authenticated | Token refresh |

### Access Control Matrix
| Role | Patient Endpoints | Doctor Endpoints | Admin Endpoints |
|------|-------------------|------------------|----------------|
| **Patient** | ✅ Full access | ❌ No access | ❌ No access |
| **Doctor** | ❌ No access | ✅ Full access | ❌ No access |
| **Admin** | ⚠️ Limited access | ⚠️ Limited access | ✅ Full access |

---

## API Documentation

### Base URL
```
http://localhost:8080/api
```

### Common Headers
```http
Authorization: Bearer <jwt-token>
Content-Type: application/json
```

### Sample API Calls

#### Authentication
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "patient@example.com",
  "password": "securepassword"
}

Response:
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": "uuid",
    "email": "patient@example.com",
    "role": "PATIENT",
    "firstName": "John",
    "lastName": "Doe"
  }
}
```

#### Health Check
```http
GET /api/public/health
Response: {"status": "OK", "timestamp": "2024-01-15T10:30:00Z"}
```

---

## Development Workflow

### Branch Strategy
- `main` - Production-ready code
- `develop` - Integration branch
- `feature/*` - Feature development
- `hotfix/*` - Critical bug fixes

### Code Quality Standards
- **Java**: Google Java Style Guide
- **TypeScript**: ESLint + Prettier
- **Commit Messages**: Conventional Commits
- **Testing**: Minimum 80% code coverage

### Development Commands

#### Backend Development
```bash
cd backend
./mvnw clean compile      # Compile project
./mvnw test               # Run tests
./mvnw spring-boot:run    # Start development server
```

#### Frontend Development
```bash
cd frontend
npm install               # Install dependencies
npm run dev              # Start development server
npm run test             # Run tests
npm run build            # Production build
```

#### Database Management
```bash
# Run migrations
cd backend
./mvnw flyway:migrate

# Reset database
docker-compose down -v
docker-compose up -d
```

---

## Testing Strategy

### Backend Testing
- **Unit Tests**: JUnit 5 + Mockito
- **Integration Tests**: Spring Boot Test
- **Security Tests**: Spring Security Test
- **Database Tests**: Testcontainers

### Frontend Testing
- **Unit Tests**: Vitest + React Testing Library
- **Component Tests**: Storybook (planned)
- **E2E Tests**: Playwright (planned)

### Running Tests
```bash
# Backend tests
cd backend && ./mvnw test

# Frontend tests
cd frontend && npm test

# All tests (CI)
./scripts/run-tests.sh
```

---

## Deployment & DevOps

### CI/CD Pipeline
| Stage | Actions |
|-------|---------|
| **Build** | Compile code, run tests, build artifacts |
| **Test** | Automated testing, security scanning |
| **Deploy** | Deploy to staging environment |
| **Release** | Production deployment (manual approval) |

### Environment Variables
| Variable | Development | Production |
|----------|-------------|------------|
| `DB_HOST` | `localhost` | `prod-db.cluster.amazonaws.com` |
| `JWT_SECRET` | Development key | Kubernetes secret |
| `SPRING_PROFILES_ACTIVE` | `dev` | `prod` |

---

## Compliance & Security

### HIPAA/GDPR Readiness
- ✅ Data encryption at rest and in transit
- ✅ Audit logging implemented
- ✅ Role-based access control
- ✅ Secure authentication system
- ⏳ Data retention policies (Phase 3)
- ⏳ Consent management (Phase 3)

### Security Features Implemented
- Password hashing with BCrypt
- JWT token expiration (24 hours)
- CORS configuration
- SQL injection prevention
- XSS protection headers

---

## Next Steps: Phase 2 Planning

### Phase 2 Objectives
1. **User Management System** (Week 3-4)
   - Patient registration flow
   - Doctor onboarding process
   - Profile management

2. **Appointment Scheduling** (Week 5-6)
   - Calendar integration
   - Availability management
   - Notification system

3. **EHR System Foundation** (Week 7-8)
   - Medical record storage
   - Document upload/download
   - Access controls

### Immediate Next Tasks
1. Set up development team access
2. Configure monitoring and logging
3. Create API documentation portal
4. Set up staging environment

---

## Support & Troubleshooting

### Common Issues

#### Database Connection Issues
```bash
# Check if PostgreSQL is running
docker ps | grep postgres

# Reset database
docker-compose down -v
docker-compose up -d
```

#### Port Conflicts
```bash
# Find processes using ports
lsof -i :3000
lsof -i :8080
lsof -i :5432

# Kill conflicting processes
kill -9 <PID>
```

#### Dependency Issues
```bash
# Backend dependencies
cd backend && ./mvnw clean install

# Frontend dependencies
cd frontend && rm -rf node_modules && npm install
```

### Getting Help
- **Documentation**: `/docs/` directory
- **Issues**: GitHub Issues board
- **Chat**: Developer Slack channel
- **Email**: dev-support@healthbridge.com

---

## Conclusion

Phase 1 has successfully established a robust foundation for the HealthBridge platform. The development environment is fully configured with modern tools and best practices, ready for feature development in Phase 2.

**Ready to proceed to Phase 2: Core Functionality Development**

---
*Documentation Version: 1.0 | Last Updated: January 15, 2024*  
*Project Phase: Phase 1 Complete | Next Phase: User Management System*
