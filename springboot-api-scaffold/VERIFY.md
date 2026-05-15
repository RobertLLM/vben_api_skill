# Verify Install

Use this checklist after installing the skill.

## 1. Check installed files

Confirm the installed path exists:

```bash
ls ~/.trae/skills/springboot-api-scaffold
```

You should at least see:

- `SKILL.md`
- `INSTALL.md`
- `VERIFY.md`
- `install.sh`
- `references/`
- `evals/`

## 2. Restart or refresh

- Restart the IDE, or
- Refresh the skills list if your client supports reloading installed skills

## 3. Trigger smoke test

Try one of these prompts:

- `帮我生成一个 Spring Boot 3 的后端 API 脚手架，带 JWT 登录、MyBatis Plus 和 Swagger。`
- `在当前目录生成标准分层的 backend-api，要求可运行，技术栈 Spring Boot 3 + MySQL + MyBatis Plus + JWT。`

## 4. Expected behavior

The assistant should prefer this skill when the request clearly asks for:

- Java backend scaffold generation
- Spring Boot 3 + Java 17
- MySQL + MyBatis Plus
- JWT login authentication
- Unified response and global exception handling
- OpenAPI / Swagger 3 documentation

## 5. If it does not trigger

- Make sure the folder name is exactly `springboot-api-scaffold`
- Make sure `SKILL.md` exists at the top level
- Restart the IDE again
- Recheck the description in `SKILL.md`
- Try a more explicit prompt that includes `Spring Boot 3`, `JWT`, and `Swagger`
