# Response Contract

Use these shapes as the default API contract.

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

Practical rules:

- Keep the top-level keys as `code`, `message`, `data`.
- Use `200` and `success` for normal success unless the user requests a different convention.
- On failures, keep the same top-level shape and set `data` to `null` or a small structured object only if it clearly helps.
- Do not invent extra envelope fields such as `timestamp`, `success`, or `error` unless the user asks for them.
- For page payloads, put paging info inside `data`, not beside it.
