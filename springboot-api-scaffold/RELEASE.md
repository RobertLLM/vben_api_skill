# Release Notes

## Package contents

This installable skill package currently includes:

- `SKILL.md`: main trigger description and generation workflow
- `INSTALL.md`: installation guide
- `VERIFY.md`: post-install verification steps
- `install.sh`: quick install script
- `references/`: generation references and acceptance standards
- `evals/`: starter eval prompts and assertion drafts

## Intended use

This package is designed for users who want Claude to generate a runnable Java backend API scaffold with:

- Spring Boot 3
- Java 17
- MySQL
- MyBatis Plus
- JWT login authentication
- Unified response wrappers
- Global exception handling
- OpenAPI / Swagger 3 documentation

## Distribution options

- Share the whole `springboot-api-scaffold/` folder
- Zip the folder manually and share the archive
- Keep it in version control and let users copy it into `~/.trae/skills/`

## Versioning suggestion

If you iterate further, consider tagging versions like:

- `v0.1.0`: initial installable draft
- `v0.2.0`: improved evals and packaging
- `v1.0.0`: validated production-ready release
