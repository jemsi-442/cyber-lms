# CYBER LMS — CyberSecurity Learning Management System

<p align="center"><img src="frontend/assets/Ninja%20Society%20%28NS%29%20logo.webp" alt="Ninja Society official logo" width="280"></p>

**Ninja Society presents CYBER LMS — CyberSecurity Learning Management System.**

Organization: **Ninja Society**  
Product: **CYBER LMS**  
Official website: [ninjasociety.site](https://ninjasociety.site)

CYBER LMS is intended to become a cybersecurity learning platform for colleges, with a multi-college SaaS operating model. This repository is an early product transition built on an AFAQ school and learning system codebase. Its current database, API and interface still contain school and madrasa concepts. Cybersecurity-specific courses, labs and practice environments are product goals; they are not represented as completed features here.

## Product vision

Give colleges a platform to organize cybersecurity learning, teach courses, assess practical progress and manage learners across campuses. The target SaaS model has one organization type, COLLEGE. Each college is a tenant and can have multiple campuses. CYBER LMS is the platform provider, not a college tenant.

The roadmap prioritizes independent platform infrastructure, explicit College and Campus authorization, an approved college academic model, then cybersecurity learning workflows and client parity.

## Platform overview

The current application has an Express API and a Flutter client. The backend source is organized around organization and branch administration, users, students, classes, attendance, learning, finance, reports and platform administration.

### Product status

| Area | Status in this source tree |
| --- | --- |
| Authentication and user roles | Backend foundations exist for institutional login, sessions and platform accounts. End-to-end security and tenant boundaries still need review. |
| Organizations and campuses | The schema has Organization and Branch models, with organization and branch identifiers on domain records. A COLLEGE-only constraint and Campus semantics are not implemented in the schema. |
| Academic and learning workflows | School-oriented student, class, attendance, assessment, curriculum and course foundations exist. College-specific programs, terms, course offerings and lecturer assignments are planned. |
| Cybersecurity learning | Cybersecurity-specific curriculum, labs and practice environments are planned. No completed cybersecurity domain workflow is verified in this codebase. |
| Platform administration | Platform account, session, MFA, invitation, audit and governance foundations exist. Their readiness for an independent CYBER service requires further validation. |
| Flutter client | Flutter screens cover selected current API workflows. The client is a migration foundation and does not have verified parity with all backend capabilities. |
| Independent SaaS infrastructure | Planned. This repository does not establish independent CYBER production services or credentials. |

These statuses describe source structure and documented implementation. They do not certify production deployment or complete security controls.

## College and Campus architecture

The target model is a multi-tenant SaaS platform with College as the only Organization type and one or more Campuses under each College. The current Prisma schema instead stores organizations and branches without an enforced college-only organization type. A branch is not yet an approved Campus domain model.

Tenant and campus access must be enforced by the server for every read, write, report, export, file and background task. Client-provided IDs are selectors, not authorization. The audit roadmap treats tenant isolation, campus assignment rules and cross-tenant testing as unfinished work.

## Administration and roles

The source defines platform roles:

- SUPER_ADMIN
- IT_SECURITY

The institutional role enum currently includes:

- ADMIN
- ACCOUNTANT
- TEACHER
- PARENT
- LEARNER

Role names alone do not establish the final CYBER permission model. College membership, campus assignment and the permissions for each role require an approved product and security design. UI visibility is not an authorization control.

## Current functional modules

Backend module directories include:

- Authentication, platform accounts and sessions
- Organizations, branches, users and invitations
- Students, guardians, classes and attendance
- Subjects, courses, lessons, media and learning progress
- Assessments, curriculum, learner and teacher workspaces
- Finance, invoices, payments and fundraising
- Reports, student reports and public inquiries

These are AFAQ-derived school and learning foundations. They require product, data-model, scope and licensing review before being treated as CYBER college functionality.

## Technology stack

- Backend: Node.js, Express and TypeScript
- Data access: Prisma ORM
- Database: MariaDB using Prisma's MySQL datasource
- Background work and cache: Redis and BullMQ
- Client: Flutter and Dart
- Tests: Vitest for backend tests; Flutter test for client tests

The backend and frontend are separate package projects. There is no root JavaScript workspace connecting them.

## System architecture

The Express API owns authentication, domain rules and persistence. Prisma maps backend models to MariaDB. Redis and BullMQ support queued work. The Flutter application calls the API for web and mobile workflows.

Existing integrations and AFAQ-specific services must be reviewed and replaced or independently configured before CYBER use. This repository does not prove that external providers, storage, domains or runtime infrastructure are independent.

## Security and tenant isolation

The source includes authentication and session handling, platform account and MFA models, role checks, audit records and security-related tests. This is a security foundation, not evidence that every route enforces consistent tenant and campus scope.

Before real college data is used, the project needs a centralized tenant context, a documented College and Campus permission matrix, linked-record validation, safe report and export scope, session revocation rules and adversarial cross-tenant tests. Use synthetic learner data in tests. Keep credentials in local or deployment secret storage, never in source control.

## Database architecture

The Prisma schema is in backend/prisma/schema.prisma; SQL migrations are in backend/prisma/migrations. Current models include organizations, branches, users, students, classes, courses, attendance, finance, payments, reports and platform accounts.

College and Campus conversion is not implemented. Database changes require a separately approved migration design and rehearsal. Do not point development commands at production data.

## Development setup

### Prerequisites

Install a supported Node.js/npm toolchain, Flutter/Dart, MariaDB and Redis. Use a disposable local development database for integration tests and any script that writes records.

### Backend

1. Create a local environment file from the template:

        cp backend/.env.example backend/.env

2. Set local database, Redis and application secrets in backend/.env. Keep that file private and untracked.
3. Install dependencies and generate the Prisma client:

        cd backend
        npm install
        npm run prisma:generate

4. Start the API:

        npm run dev

The backend scripts include database setup and migration commands. Review their safeguards and target configuration before running them; this README does not authorize database operations.

### Flutter client

From the frontend directory, fetch Flutter packages and launch a development target after configuring its API base URL:

        cd frontend
        flutter pub get
        flutter run -d chrome

## Testing and quality checks

Backend commands available from backend/ include:

        npm test
        npm run typecheck
        npm run build

Flutter tests can be run from frontend/:

        flutter test

Some backend integration tests and smoke scripts need MariaDB, Redis or a disposable environment. Review each script before running it. Tests should use synthetic learner records, never real child data.

## Repository structure

        backend/    Express API, Prisma schema, migrations, scripts and tests
        frontend/   Flutter application and widget tests
        docs/       Product, architecture and operational documentation
        scripts/    Root development and release helpers
        .github/    GitHub workflows

The codebase still contains AFAQ names and school/madrasa-oriented modules. Their presence records source lineage and does not mean those concepts are part of the final CYBER product.

## Roadmap

1. Establish the independent CYBER repository and review source, asset and license scope.
2. Define separate platform infrastructure and secret ownership.
3. Specify College-only tenancy, Campus membership and server authorization.
4. Design college academic models and data migration dependencies.
5. Adapt learning, assessment, finance and reporting to approved college workflows.
6. Build cybersecurity-specific course and lab workflows.
7. Bring the Flutter client to approved API parity and complete security and release testing.

Each stage needs its own product and security acceptance. The presence of a roadmap item does not mean implementation is complete.

## Contributing

Keep changes scoped and reviewable. Describe user-visible behavior, data and permission implications, and migration requirements. Add focused tests with synthetic data for new or changed workflows. Do not include secrets, real learner records, private exports, local environment files or generated build output.

No repository-wide license file is currently present. Public visibility does not grant a general reuse license. Review asset ownership and select a license before accepting external contributions or making broader reuse claims.

## Project status

This is a development repository for a planned cybersecurity learning product. The current implementation is an AFAQ-derived school and learning platform foundation. College-only tenancy, full campus isolation and cybersecurity-specific learning features remain planned or require further verification. No production readiness claim is made.
