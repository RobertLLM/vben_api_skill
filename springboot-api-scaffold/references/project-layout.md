# Project Layout

Default project tree:

```text
backend-api
├── pom.xml
├── README.md
├── src/main/java/com/example/api
│   ├── ApiApplication.java
│   ├── common
│   │   ├── ApiResponse.java
│   │   ├── ErrorCode.java
│   │   └── PageResponse.java
│   ├── config
│   │   └── JwtConfig.java
│   ├── controller
│   │   └── UserController.java
│   ├── dto
│   │   └── LoginDTO.java
│   ├── entity
│   │   └── User.java
│   ├── exception
│   │   ├── BusinessException.java
│   │   └── GlobalExceptionHandler.java
│   ├── mapper
│   │   └── UserMapper.java
│   ├── openapi
│   │   └── OpenApiConfig.java
│   ├── security
│   │   ├── JwtFilter.java
│   │   └── JwtUtil.java
│   ├── service
│   │   ├── UserService.java
│   │   └── impl
│   │       └── UserServiceImpl.java
│   └── vo
│       └── UserVO.java
└── src/main/resources
    ├── application.yml
    ├── db
    │   └── init.sql
    └── mapper
        └── UserMapper.xml
```

File responsibilities:

- `ApiApplication.java`: Spring Boot startup class.
- `ApiResponse.java`: common response wrapper with generic payload.
- `PageResponse.java`: paginated payload wrapper for `items`, `total`, `page`, `pageSize`.
- `ErrorCode.java`: shared business error codes and default messages.
- `JwtConfig.java`: binds JWT settings from configuration.
- `UserController.java`: login endpoint and sample protected endpoints.
- `LoginDTO.java`: login request payload with validation annotations.
- `User.java`: MyBatis Plus entity for the default `user` table, including mappings for `note`, `nick_name`, `create_at`, `update_at`, and `delete_at`.
- `BusinessException.java`: domain-level runtime exception.
- `GlobalExceptionHandler.java`: exception-to-response mapping.
- `UserMapper.java`: MyBatis Plus mapper.
- `OpenApiConfig.java`: OpenAPI metadata and bearer auth scheme.
- `JwtFilter.java`: reads bearer token, validates it, and stores current user context.
- `JwtUtil.java`: creates and parses JWT tokens.
- `UserService.java`: service contract for login and current user retrieval.
- `UserServiceImpl.java`: service implementation using mapper access.
- `UserVO.java`: outward-facing user view object without password.
- `application.yml`: app, datasource, MyBatis Plus, and JWT configuration.
- `UserMapper.xml`: optional custom SQL such as login query or detail query.
- `init.sql`: default schema and optional seed data for `user`, `casbin_rule`, and `router`.
