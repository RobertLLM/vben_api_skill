# Assertion Drafts

Use these as candidate assertions when running benchmark-style evals for this skill.

## Eval 1: default `backend-api` scaffold

- Generates `backend-api/pom.xml` and uses Spring Boot 3 with Java 17.
- Generates the standard layered package tree under `com.example.api`.
- Includes `ApiResponse`, `PageResponse`, `BusinessException`, and `GlobalExceptionHandler`.
- Includes `POST /api/auth/login` and a token-based user info endpoint such as `GET /api/user/info`.
- Includes JWT config, utility, and request filter classes.
- Includes `application.yml`, `init.sql`, `UserMapper.xml`, and `README.md`.
- `init.sql` contains the default `user`, `casbin_rule`, and `router` tables.
- The generated `User` mapping follows fields like `nick_name`, `create_at`, `update_at`, and `delete_at`.
- Response examples and page structure match the documented contract.

## Eval 2: custom package and project name

- Uses project name `admin-api`.
- Uses package root `com.acme.admin` consistently in file paths and package declarations.
- Still preserves the required layered structure and auth flow.
- Pagination model uses `items`, `total`, `page`, and `pageSize`.
- README and configuration reflect the custom project identity.

## Eval 3: team-friendly starter

- README contains startup, DB init, Swagger, and token usage instructions.
- `init.sql` creates the default `user`, `casbin_rule`, and `router` tables.
- Swagger config includes bearer token support.
- The generated code favors readability and avoids empty placeholder implementations.
- No password field is exposed in outward-facing response objects.

## Cross-eval failure checks

- No old Swagger 2 dependency is used.
- No `javax.validation.*` imports are introduced in Spring Boot 3 code.
- The protected endpoint is not left unsecured by accident.
- Errors are returned in unified JSON instead of framework-default HTML pages.
- The skill does not silently change `nick_name` to `nickname` or `create_at` to `create_time`.
