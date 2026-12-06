# Wealth Ibe

**Backend & Full-Stack Engineer** · Nigeria (WAT, UTC+1)  
ohealumeibewealth@gmail.com · [github.com/wib3](https://github.com/wib3) · [wealth-ibe.netlify.app](https://wealth-ibe.netlify.app/) · [linkedin.com/in/wealth-ibe](https://www.linkedin.com/in/wealth-ibe/)

## Summary

Backend-focused engineer who ships complete systems in Go and Python. Built and
deployed a live multi-tenant operations platform with authenticated APIs,
HMAC-signed sessions, relational schemas and automated tests. Comfortable across
database design, Next.js front ends and GitHub Actions CI.

## Skills

**Languages:** Go, Python, TypeScript, SQL  
**Data:** PostgreSQL, SQLite, Supabase, Row Level Security, schema design, indexes, migrations  
**Web & APIs:** REST, JSON APIs, Next.js 15, React 19, FastAPI, HTML templates, Tailwind CSS  
**Security:** bcrypt, HMAC-SHA256 session signing, JWT, IDOR/ownership checks  
**Testing & delivery:** go test/httptest, Vitest, unittest, GitHub Actions, Docker, Linux, Git

## Selected projects

### ApexWash — multi-tenant laundry operations platform

*Go, SQLite, HTML templates, HMAC sessions, GitHub Actions* · [Live](https://apexwash.onrender.com) · [Code](https://github.com/wib3/apexwash)

- Designed a three-table SQLite schema (`users`, `services`, `orders`) with a foreign key and indexes; embedded the schema and apply it idempotently at startup.
- Implemented dual customer/staff authentication with bcrypt password hashing and HMAC-SHA256-signed HttpOnly cookies; added ownership checks so receipts and API results are isolated per customer.
- Built a protected JSON API (`GET /api/orders`), CSV accounting export and printable receipts in one Go service with no web framework.
- Wrote 14 unit and HTTP integration tests against in-memory SQLite; added GitHub Actions running gofmt, go vet, `go test -race` and `go build`; documented the API with OpenAPI and a reproducible walkthrough.

### Sntino Cleaners — dry-cleaning business platform

*Next.js 15, Go, Python, Supabase/PostgreSQL* · [Code](https://github.com/wib3/sntino)

- Built a customer-facing booking platform with a Next.js 15 front end, a Go REST API (chi, pgx, JWT authentication) and a Python email worker.
- Designed the Postgres schema with Row Level Security and five SQL migrations; added 41 Vitest tests.
- GitHub Actions CI covers the web app (lint, typecheck, tests), the Go API (vet, build) and the Python worker (dependency install, compile).

### Hospital Management System — private team project

*Go, Python/FastAPI, PostgreSQL, HL7/FHIR*

- Single-tenant hospital system covering 12+ modules from registration through nursing, NHIA billing, pharmacy and laboratory.
- Go core workflows with JWT authentication and permission middleware; FastAPI service for HL7/FHIR interoperability; integration tests against PostgreSQL in CI.
- Private repository; architecture walkthrough available on request.

### CampusFlow — campus helpdesk CLI

*Python, JSON storage, unittest* · [Code](https://github.com/wib3/campusflow-roland)

- Implemented ticket creation and validation, automatic priority scoring, assignment, lifecycle rules, search and reporting.
- Built the JSON persistence layer and 45 unittest tests; added GitHub Actions CI.

## Experience

### Junior Software Engineer — Learn2Earn NG

February 2026 – Present · Nigeria

- Completed backend modules in Go and Python covering HTTP services, relational databases, authentication and automated testing.
- Built and deployed the projects above; added CI and API documentation so the implementations can be verified.

## Education

**BYU-Pathway Worldwide** — B.S. Software Development, in progress (October 2026 – October 2029, virtual)

**Federal Government College, Otobi** — Senior Secondary School Certificate (SSCE, WAEC), 2023

## Links

- API contract: [openapi.yaml](https://github.com/wib3/apexwash/blob/main/openapi.yaml)
- API walkthrough: [docs/api-walkthrough.md](https://github.com/wib3/apexwash/blob/main/docs/api-walkthrough.md)
- Database schema: [schema.sql](https://github.com/wib3/apexwash/blob/main/schema.sql)

---

*Keep this to one page when exporting to PDF. Replace bracketed placeholders
with real information if you add any.*
