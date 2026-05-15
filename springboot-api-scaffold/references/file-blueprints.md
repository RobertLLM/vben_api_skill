# File Blueprints

Use these blueprints to avoid generating empty placeholder files.

## `ApiApplication.java`

- Spring Boot startup class
- Includes `@SpringBootApplication`
- Includes mapper scanning if needed, for example `@MapperScan("...mapper")`

## `common/ApiResponse.java`

- Generic wrapper: `ApiResponse<T>`
- Fields: `code`, `message`, `data`
- Static factories: `success()`, `success(T data)`, `failure(Integer code, String message)`

## `common/PageResponse.java`

- Generic page payload: `PageResponse<T>`
- Fields: `items`, `total`, `page`, `pageSize`
- No extra status fields inside this class

## `common/ErrorCode.java`

- Can be enum or constants class
- Should cover at least:
  - `SUCCESS`
  - `BAD_REQUEST`
  - `UNAUTHORIZED`
  - `FORBIDDEN` if used
  - `NOT_FOUND` if used
  - `SYSTEM_ERROR`
  - `LOGIN_FAILED`

## `exception/BusinessException.java`

- Runtime exception
- Stores business code and message
- Supports direct throwing from service layer

## `exception/GlobalExceptionHandler.java`

- Uses `@RestControllerAdvice`
- Converts validation and business exceptions into `ApiResponse`
- Maps not-found errors to a 404-style response (e.g. `NoHandlerFoundException` and `NoResourceFoundException`)
- Handles generic `Exception`
- Keeps error payload stable and readable

## `config/JwtConfig.java`

- Uses `@ConfigurationProperties(prefix = "jwt")`
- Contains at least:
  - `secret`
  - `expireTime`
  - `issuer` or optional subject-related config

## `security/JwtUtil.java`

- Generates token from user id and username
- Parses token claims
- Validates expiration
- Keeps implementation compatible with JJWT on Java 17

## `security/JwtFilter.java`

- Reads bearer token from `Authorization` header
- Skips public endpoints like `/api/users/login` and Swagger-related paths
- Rejects invalid tokens with unified JSON response
- Makes current user info available to downstream code

## `entity/User.java`

- Maps to the default `user` table from `references/default-schema.sql`
- Includes core fields:
  - `id`
  - `username`
  - `password`
  - `note`
  - `nickName`
  - `status`
  - `createAt`
  - `updateAt`
  - `deleteAt`
- Uses field mapping where Java names differ from DB columns, especially:
  - `nickName` -> `nick_name`
  - `createAt` -> `create_at`
  - `updateAt` -> `update_at`
  - `deleteAt` -> `delete_at`

## `mapper/UserMapper.java`

- Extends `BaseMapper<User>`
- Optional custom method for username lookup

## `resources/mapper/UserMapper.xml`

- Only add custom SQL that the Java side actually uses
- Typical custom query:
  - find by username
  - find detail by id

## `service/UserService.java`

- Declares login behavior
- Declares current-user lookup behavior
- Avoids leaking framework details into controller

## `service/impl/UserServiceImpl.java`

- Validates login credentials
- Throws `BusinessException` on invalid login
- Converts entity to `UserVO`
- Delegates JWT creation to `JwtUtil`

## `controller/UserController.java`

- Uses `@RestController`
- Exposes `/login`
- Exposes `/me`
- If an `{id}` path is used, restrict it to digits (e.g. `/{id:\\d+}`) so `/api/auth/codes` does not get misrouted and become a 500
- Uses `@Valid` on request DTOs
- Returns `ApiResponse`

## `dto/LoginDTO.java`

- Fields: `username`, `password`
- Uses validation annotations such as `@NotBlank`

## `vo/UserVO.java`

- Public output only
- Must not include password

## `openapi/OpenApiConfig.java`

- Configures OpenAPI title/version
- Adds bearer token security scheme
- Makes Swagger UI usable for protected endpoints

## `resources/application.yml`

- Configures:
  - `server.port`
  - `spring.profiles.active`
  - `mybatis-plus.mapper-locations`
  - `mybatis-plus.configuration.map-underscore-to-camel-case`
  - `jwt.*`

## `resources/application-*.yml`

- Split environment-specific config into:
  - `application-test.yml` (commit to git)
  - `application-dev.yml` (do not commit)
  - `application-local.yml` (do not commit)
  - `application-prod.yml` (do not commit; prefer env placeholders)
- Put `spring.datasource.*` in these profile files, not in `application.yml`
- Add `.gitignore` rules so only `application-test.yml` is tracked

## `resources/db/init.sql`

- Creates the default `user`, `casbin_rule`, and `router` tables
- Keeps field names aligned with the provided schema
- If seed data is added, appends it after the DDL instead of rewriting the schema

## `README.md`

- Describes startup prerequisites
- Shows schema initialization steps
- Provides sample login request
- Provides Swagger URL
- Explains Bearer token usage

## Router CRUD + page

## `entity/Router.java`

- Maps to the default `router` table from `references/default-schema.sql`
- Fields:
  - `id`
  - `path`
  - `name`
  - `redirect`
  - `title`
  - `icon`
  - `component`
  - `parent`
  - `orderNo` (maps to DB column `orderNo`)
  - `status`
  - `createAt`
  - `updateAt`
  - `deleteAt`

## `mapper/RouterMapper.java`

- Extends `BaseMapper<Router>`

## `service/RouterService.java`

- Declares create/update/delete/get/page methods

## `controller/RouterController.java`

- Base path: `/api/router`
- Exposes:
  - `POST /api/router`
  - `PUT /api/router/{id}`
  - `DELETE /api/router/{id}`
  - `GET /api/router/{id}`
  - `GET /api/router/page`
