# Quality Bar

Treat the scaffold as incomplete unless it meets this minimum bar.

## Must be runnable

- The project can compile after the user fills in MySQL connection info.
- Package names and folder paths are consistent.
- Imports use Spring Boot 3 compatible `jakarta.*` packages where applicable.

## Must be coherent

- Generated code is not a pile of empty classes.
- Controller, service, mapper, entity, DTO, VO, exception, and config classes are wired together.
- The login endpoint can actually produce a token.
- The protected endpoint can actually read token-derived user info.
- The generated `User` entity and mapper logic match the default `user` table fields instead of inventing a different schema.
- Calling a non-existent API path returns a 404-style response (not a 500).

## Must be safe enough for a starter

- Password is not returned in outward-facing responses.
- JWT secret is externalized to configuration.
- Public paths and protected paths are clearly separated.
- Invalid token handling returns JSON instead of an HTML error page.

## Must be useful to a real team

- `README.md` tells a new developer how to start the app.
- `init.sql` contains the default `user`, `casbin_rule`, and `router` tables.
- Swagger docs are available and include bearer auth guidance.
- Response and page contracts match the documented standard.
- Router CRUD + page endpoints exist for the default `router` table.

## Avoid these failure modes

- Generating only a directory tree without implementation
- Mixing old Swagger 2 libraries with Spring Boot 3
- Using `javax.validation.*` in a Boot 3 project
- Returning raw entities with password fields
- Writing JWT code without any filter or request interception path
- Adding pagination fields at the top level instead of inside `data`
- Replacing the provided default schema with different column names such as `nickname`, `create_time`, or `update_time`
