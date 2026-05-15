# Install Guide

This skill is distributed as a normal skill directory. The folder must contain `SKILL.md` plus its `references/` and `evals/` subdirectories.

## Install from folder

1. Locate the skill folder:

```text
springboot-api-scaffold/
```

2. Copy it into your local skills directory:

```bash
mkdir -p ~/.trae/skills
cp -R springboot-api-scaffold ~/.trae/skills/
```

3. Restart the IDE or refresh the skills list if your client supports it.

### Quick install with script

If you are inside the skill directory, you can also run:

```bash
chmod +x install.sh
./install.sh
```

This copies the current skill directory to `~/.trae/skills/springboot-api-scaffold`.

## Install from zip

1. Unzip `springboot-api-scaffold.zip`.
2. Copy the extracted `springboot-api-scaffold/` directory into `~/.trae/skills/`.
3. Restart the IDE or refresh skills.

## Expected installed path

```text
~/.trae/skills/springboot-api-scaffold/
  SKILL.md
  INSTALL.md
  VERIFY.md
  RELEASE.md
  references/
  evals/
```

## Trigger examples

After installation, prompts like these should trigger the skill:

- "帮我生成一个 Spring Boot 3 的后端 API 脚手架，带 JWT 登录、MyBatis Plus 和 Swagger。"
- "给我一个 Java 17 后端 starter，MySQL + MyBatis Plus + JWT + 统一返回体。"
- "在当前目录生成标准分层的 backend-api，要求可运行。"

## Notes

- This skill describes how to generate a runnable scaffold; it is not the scaffold project itself.
- If your environment blocks direct writes to `~/.trae/skills`, keep the folder anywhere convenient and copy it manually through Finder or your IDE.
