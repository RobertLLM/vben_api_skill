# Implementation Checklist

Use this checklist before finishing scaffold generation.

## Dependency and build

- `pom.xml` uses Spring Boot 3 and Java 17.
- MySQL, MyBatis Plus, JWT, validation, and springdoc dependencies are present.
- Dependency versions are compatible with Boot 3 and Jakarta packages.

## Structure

- Project name defaults to `backend-api` unless overridden.
- Package root defaults to `com.example.api` unless overridden.
- Files and folders match `project-layout.md`.

## Auth flow

- Login endpoint exists.
- JWT generation exists.
- Protected sample endpoint exists.
- Invalid or missing token returns a unified error response.

## Data layer

- `User` entity maps to the default `user` table fields from `default-schema.sql`.
- `UserMapper` exists.
- `UserMapper.xml` exists if custom SQL is needed.
- `init.sql` contains the default `user`, `casbin_rule`, and `router` tables.
- If seed data is added, it does not rewrite the provided schema.
- `Router` entity maps to the default `router` table fields from `default-schema.sql`.
- `RouterMapper` exists.

## API contract

- Unified response wrapper exists.
- Page response model exists.
- Global exception handler uses the same response contract.
- Non-existent API paths return a 404-style response (not a 500).

## Docs and startup

- OpenAPI config exists.
- Swagger UI path is documented in `README.md`.
- `application.yml` contains common config and selects a default profile.
- `application-test.yml` exists and is committed.
- `application-dev.yml`, `application-local.yml`, and `application-prod.yml` exist but are ignored by git.
- `README.md` includes startup steps and example requests.

## Final verification

- Package names are consistent.
- No leftover `javax.*` imports in Spring Boot 3 code.
- Mapper scan or mapper annotations are configured.
- The user is told what to configure before first run.
- The schema still uses `nick_name`, `create_at`, `update_at`, and `delete_at` rather than renamed replacements.
- A non-existent path like `/api/auth/codes` returns a 404-style response rather than matching a `{id}` handler and turning into a 500.
- Router CRUD endpoints exist and compile: `POST/PUT/DELETE/GET /api/router` plus `GET /api/router/page`.
