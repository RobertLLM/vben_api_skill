# API Spec

Use this as the minimum runnable API baseline unless the user requests a different contract.

## Base path

- Default base paths:
  - Auth: `/api/auth`
  - User info: `/api/user`

## Required endpoints

### `POST /api/auth/login`

Purpose:

- Accept username and password.
- Validate the request body.
- Verify the user exists and is enabled.
- Return a JWT token plus a sanitized user view.

Recommended request body:

```json
{
  "username": "admin",
  "password": "123456"
}
```

Recommended success response:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "token": "jwt-token-here",
    "tokenType": "Bearer",
    "user": {
      "id": 1,
      "username": "admin",
      "nickName": "Administrator",
      "status": 1
    }
  }
}
```

Recommended failure cases:

- Unknown username or wrong password
- Disabled account
- Invalid request body

### `GET /api/auth/me`

Purpose:

- Read the JWT token from the `Authorization` header.
- Return the current logged-in user's public information.

Recommended request header:

```text
Authorization: Bearer <token>
```

Recommended success response:

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "username": "admin",
    "nickName": "Administrator",
    "status": 1
  }
}
```

Recommended failure response:

```json
{
  "code": 401,
  "message": "Unauthorized",
  "data": null
}
```

### `GET /api/user/info`

Purpose:

- Read the JWT token from the `Authorization` header.
- Return the current logged-in user's public information (same intent as `/api/auth/me`).

## Optional demo endpoints

Add one of the following only if it helps demonstrate the scaffold:

- `GET /api/auth/{id}` (recommend restricting `{id}` to digits only)
- `GET /api/auth/page?page=1&pageSize=10`

## Router management endpoints

Base path: `/api/router`

All endpoints require bearer auth.

- `POST /api/router` create router
- `PUT /api/router/{id}` update router
- `DELETE /api/router/{id}` delete router (soft delete by setting `delete_at`)
- `GET /api/router/{id}` get router detail
- `GET /api/router/page?page=1&pageSize=10&name=&path=&parent=&status=` page query

If you add a paging endpoint, make sure it returns the paginated response shape from `response-contract.md`.

## DTO and VO expectations

- `LoginDTO` should contain validation annotations for `username` and `password`.
- `UserVO` must not expose the password field.
- If login returns both token and user info, either create a small login response VO or return a structured map only if keeping the scaffold minimal matters more than purity.

## Database baseline

The default schema should support the endpoints above with these tables:

- `user`
- `casbin_rule`
- `router`

The `user` table should follow `references/default-schema.sql`, especially these columns:

- `id`
- `username`
- `password`
- `note`
- `nick_name`
- `status`
- `create_at`
- `update_at`
- `delete_at`

If the scaffold adds demo data, it can insert an admin account after the schema statements, but it should not replace the provided table definitions.
