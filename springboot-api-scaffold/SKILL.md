---
name: springboot-api-scaffold
description: "Generate a runnable Java backend API scaffold with Spring Boot 3 and Java 17. Use this skill whenever the user wants a generic backend scaffold, admin API starter, monolith API template, or asks for Spring Boot + MySQL + MyBatis Plus + JWT login auth + unified response + global exception handling + OpenAPI/Swagger 3 docs, even if they only describe the stack or folder structure without explicitly asking for a scaffold."
---

# Spring Boot API Scaffold

Create a runnable backend project skeleton for Spring Boot 3 (Java 17) with MySQL, MyBatis Plus, JWT authentication, unified response wrappers, global exception handling, and OpenAPI/Swagger 3 docs.

## When to use this skill

Use this skill when the user wants any of the following:

- A new Java backend API scaffold or starter project.
- A Spring Boot 3 monolith with layered architecture.
- A backend skeleton that includes login/authentication, MyBatis Plus, MySQL, or Swagger.
- A reusable internal template that can be cloned and extended quickly.
- A standardized API project with response wrappers, pagination format, exception handling, and a basic user login flow.

## Outcome

Produce a project that is immediately runnable after the user configures MySQL credentials and creates the target database.

Unless the user asks otherwise, generate a project named `backend-api` with the package root `com.example.api` and the standard layered structure described in `references/project-layout.md`.

Before generating code, read these references:

- `references/project-layout.md`
- `references/response-contract.md`
- `references/api-spec.md`
- `references/file-blueprints.md`
- `references/quality-bar.md`
- `references/default-schema.sql`

## Core workflow

Follow this sequence:

1. Confirm the target directory and whether to create a fresh project or adapt an existing one.
2. Inspect the workspace before editing so unrelated user files are not overwritten.
3. Generate a Maven-based Spring Boot 3 project using Java 17.
4. Add the required dependencies for web, validation, MySQL, MyBatis Plus, JWT, and OpenAPI.
5. Create the layered package structure and wire the minimum runnable example around user login and current-user profile access.
6. Add a unified response model, pagination response model, business exception, and global exception handler.
7. Add JWT configuration, utility, and request filter so protected endpoints can read and validate bearer tokens.
8. Add MyBatis Plus mapper, entity, service, controller, and mapper XML for the default schema, centered on the `user` table and accompanied by `casbin_rule` and `router` tables in `init.sql`.
9. Add `application.yml` for common configuration and split datasource settings into `application-<profile>.yml` files. Commit only `application-test.yml` and ignore `application-dev.yml`, `application-local.yml`, and `application-prod.yml` via `.gitignore`.
10. Verify the project structure and, when feasible, run a build or diagnostics check.

Do not stop after generating only the folder structure. The scaffold is only complete when the code paths for login, token generation, token parsing, protected endpoint access, unified error handling, and Swagger access are all present and consistent.

## Default stack

Match these defaults unless the user explicitly overrides them:

- Framework: Spring Boot 3.x
- JDK: Java 17
- Build tool: Maven
- Database: MySQL 8+
- ORM/Data access: MyBatis Plus
- Authentication: JWT bearer token
- API docs: springdoc OpenAPI / Swagger UI

Read `references/response-contract.md` before implementing the response layer.

Use `references/api-spec.md` as the minimum endpoint contract, `references/file-blueprints.md` to avoid empty placeholder classes, and `references/default-schema.sql` as the default database schema.

## Required API contracts

Normal response:

```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

Paginated response:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "items": [],
    "total": 100,
    "page": 1,
    "pageSize": 10
  }
}
```

Keep field names exactly as `code`, `message`, `data` unless the user requests a different standard.

## Files to generate

Generate the files listed in `references/project-layout.md`.

At minimum, include:

- `pom.xml`
- `src/main/java/com/example/api/ApiApplication.java`
- `src/main/java/com/example/api/config/JwtConfig.java`
- `src/main/java/com/example/api/controller/UserController.java`
- `src/main/java/com/example/api/service/UserService.java`
- `src/main/java/com/example/api/service/impl/UserServiceImpl.java`
- `src/main/java/com/example/api/mapper/UserMapper.java`
- `src/main/java/com/example/api/entity/User.java`
- `src/main/java/com/example/api/dto/LoginDTO.java`
- `src/main/java/com/example/api/vo/UserVO.java`
- `src/main/java/com/example/api/common/ApiResponse.java`
- `src/main/java/com/example/api/common/PageResponse.java`
- `src/main/java/com/example/api/common/ErrorCode.java`
- `src/main/java/com/example/api/exception/BusinessException.java`
- `src/main/java/com/example/api/exception/GlobalExceptionHandler.java`
- `src/main/java/com/example/api/security/JwtFilter.java`
- `src/main/java/com/example/api/security/JwtUtil.java`
- `src/main/java/com/example/api/openapi/OpenApiConfig.java`
- `src/main/resources/application.yml`
- `src/main/resources/mapper/UserMapper.xml`
- Recommended: `src/main/resources/db/init.sql`, `README.md`

If the user asks for a "可运行" scaffold, treat `init.sql` and `README.md` as required unless they explicitly say to skip them.

## Minimum runnable baseline

The default generated project should include all of the following:

- A valid `pom.xml` with compatible Spring Boot 3 dependencies
- A startup class with mapper scanning if needed
- `init.sql` that contains the default `user`, `casbin_rule`, and `router` tables from `references/default-schema.sql`
- `POST /api/users/login`
- `GET /api/users/me`
- JWT generation and parsing
- Unified response wrapper and page response model
- Global exception handling for validation, business, auth, and generic exceptions
- Swagger UI with bearer token support
- `README.md` that explains how to initialize the database and run the app

If any of these are missing, the scaffold is not complete enough for this skill's purpose.

## Implementation guidance

### Dependencies

Prefer stable dependencies that work cleanly with Spring Boot 3:

- `spring-boot-starter-web`
- `spring-boot-starter-validation`
- `spring-boot-starter-aop`
- `mysql-connector-j`
- `mybatis-plus-boot-starter`
- `jjwt-api`, `jjwt-impl`, `jjwt-jackson`
- `springdoc-openapi-starter-webmvc-ui`
- `lombok`

Do not use outdated Swagger 2 dependencies or legacy `javax.*` APIs that conflict with Spring Boot 3.

### Authentication scope

Implement a practical baseline, not a full RBAC system. The default auth flow should include:

- `POST /api/users/login` for username/password login
- JWT generation after successful login
- `GET /api/users/me` as a protected endpoint that reads the current user from the token
- `GET /api/user/info` as a protected endpoint that reads the current user from the token
- Optional demo endpoints such as `GET /api/users/{id}` or a paged list if they help illustrate the scaffold

Use the request and response examples in `references/api-spec.md` to keep the generated login and `me` endpoints concrete.

### Error handling

Use a business exception plus a global exception handler. Handle at least:

- Business exceptions
- Validation exceptions
- Generic uncaught exceptions
- Authentication failures such as missing or invalid JWT

Return the unified response structure instead of raw stack traces.

### Response design

Use a single generic wrapper for normal responses and a dedicated page payload model for paginated results.

Provide factory methods such as:

- `success()`
- `success(data)`
- `failure(code, message)`

### Swagger/OpenAPI

Expose Swagger UI and document the login and protected endpoints. Include:

- API title, version, and short description
- Bearer token security scheme
- Guidance for `Authorization: Bearer <token>`

### MyBatis Plus

Use MyBatis Plus for the base mapper and keep the sample easy to extend. By default, model the `user` table from `references/default-schema.sql`. The sample `User` entity should usually include:

- `id`
- `username`
- `password`
- `note`
- `nickName`
- `status`
- `createAt`
- `updateAt`
- `deleteAt`

Use camelCase Java fields with explicit MyBatis Plus field mapping where needed, such as `nickName -> nick_name`, `createAt -> create_at`, `updateAt -> update_at`, and `deleteAt -> delete_at`.

If custom SQL is unnecessary, keep `UserMapper.xml` minimal but still valid. If custom login lookup is used, make sure the Java mapper interface and XML stay aligned. Do not silently replace the default schema with a different primary key or different timestamp field names unless the user explicitly asks for that change.

### Security design

If full Spring Security setup would make the skeleton too heavy, prefer a lightweight JWT filter plus utility and keep auth logic isolated in `security/` and `config/`.

### Configuration defaults

Use `application.yml` for common settings such as server port, MyBatis Plus, JWT, and springdoc, and select a default profile.

Put `spring.datasource.*` in profile files:

- `application-test.yml` (commit)
- `application-dev.yml` (ignore)
- `application-local.yml` (ignore)
- `application-prod.yml` (ignore; prefer env placeholders)

### README expectations

When generating `README.md`, include:

- Stack summary
- Required environment versions
- How to create the database
- How to start the app
- Default Swagger URL
- Example login request and response
- How to pass the JWT token to protected endpoints

Also include the demo username/password seeded by `init.sql`, or explicitly tell the user to change it before production use.

If you add seed data, preserve the provided table definitions first and then append inserts afterward rather than rewriting the schema.

## Editing behavior

When creating the scaffold in an existing repository:

- Do not delete unrelated files.
- Do not rename package roots unless the user requests it.
- Reuse the user's package name if one already exists and is clearly intended.
- If existing conventions differ from the default tree, adapt carefully and explain the deviation.

## Verification

After generation, verify as much as the environment allows:

- Check that package names and file paths match.
- Check that imports are compatible with Spring Boot 3 and Jakarta namespaces.
- Run diagnostics or a Maven build when feasible.
- If the app cannot run yet, tell the user exactly what remains, such as database credentials or schema creation.

Use `references/quality-bar.md` as the acceptance standard before claiming the scaffold is finished.

## Final response expectations

After using this skill, report:

- The generated project path
- The main files created
- Any configuration the user still needs to fill in
- The startup command, usually `mvn spring-boot:run`
- The Swagger URL, usually `http://localhost:8080/swagger-ui.html` or the configured equivalent

## Example prompts this skill should handle

- "帮我生成一个 Spring Boot 3 的后端 API 脚手架，带 JWT 登录、MyBatis Plus 和 Swagger。"
- "I need a reusable Java 17 backend starter with MySQL, unified API responses, and global exception handling."
- "在当前目录做一个标准分层的 backend-api，后端技术栈固定为 Spring Boot 3 + MyBatis Plus + JWT。"

## Reference files

- `references/project-layout.md`: target directory tree and file responsibilities
- `references/response-contract.md`: response and page contract details
- `references/implementation-checklist.md`: pre-finish checklist to avoid omissions
- `references/api-spec.md`: concrete login and protected endpoint contract
- `references/file-blueprints.md`: per-file implementation expectations
- `references/quality-bar.md`: acceptance bar for a runnable scaffold
- `references/default-schema.sql`: default MySQL schema for `user`, `casbin_rule`, and `router`
