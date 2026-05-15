# springboot-api-scaffold

这是一个用于快速生成后端 API 工程骨架的 Trae Skill，默认输出一个可运行的 Spring Boot 3（Java 17）后端脚手架，面向前端 **Vben Admin** 的常见对接方式做了约定化设计（JWT Bearer 鉴权、统一返回体、基础用户登录与当前用户信息、可扩展的 Router 模块等），用于团队快速起步与二次开发。

## 适配 Vben Admin 的设计点

- 统一返回结构：默认使用 `code / message / data` 的响应封装，便于前端统一处理成功与错误。
- 鉴权方式：默认使用 `Authorization: Bearer <token>` 的 JWT 鉴权，覆盖登录与受保护接口访问的最小闭环。
- 用户信息接口：提供登录与“当前用户信息”类接口（例如 `GET /api/auth/me`、`GET /api/user/info`），便于前端初始化用户态。
- Router 模块基线：提供 `router` 表结构与 Router CRUD + page 的基线接口约定，便于后续接入前端动态路由/菜单能力。

具体接口与返回结构以 [api-spec.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/references/api-spec.md) 与 [response-contract.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/references/response-contract.md) 为准。

## 使用方式

- 安装：参考 [INSTALL.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/INSTALL.md) 或直接执行 `install.sh`
- 校验：参考 [VERIFY.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/VERIFY.md)
- 触发示例（任意一种即可）
  - “生成一个 Spring Boot 3 的后端 API 脚手架，带 JWT、MyBatis Plus、Swagger”
  - “做一个适配 vben admin 的后端快速开发模板（Spring Boot 3 + JWT + 统一返回体）”

该 Skill 的目标输出是一个新的后端工程（默认名 `backend-api`），并非本目录本身就是可运行后端项目。

## 生成的后端工程目录（默认）

默认目标工程布局见 [project-layout.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/references/project-layout.md)，核心结构如下：

```text
backend-api
├── pom.xml
├── README.md
├── src/main/java/com/example/api
│   ├── ApiApplication.java
│   ├── common/                统一返回体与分页模型
│   ├── config/                JWT 配置绑定
│   ├── controller/            登录与示例受保护接口
│   ├── dto/                   请求 DTO（含校验注解）
│   ├── entity/                MyBatis Plus 实体（对齐默认 schema）
│   ├── exception/             业务异常与全局异常处理
│   ├── mapper/                Mapper 接口
│   ├── openapi/               Swagger/OpenAPI 配置（Bearer 支持）
│   ├── security/              JWT 工具与过滤器
│   ├── service/               业务服务层
│   └── vo/                    对外 VO（不暴露密码）
└── src/main/resources
    ├── application.yml
    ├── db/init.sql
    └── mapper/UserMapper.xml
```

默认数据库表结构基线来自 [default-schema.sql](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/references/default-schema.sql)（`user` / `casbin_rule` / `router`）。

## 本 Skill 包目录说明

```text
springboot-api-scaffold/
├── SKILL.md                   Skill 主说明：触发条件、默认栈、生成流程与最低可运行基线
├── INSTALL.md                 安装说明
├── VERIFY.md                  安装后验证清单与触发冒烟测试
├── RELEASE.md                 发布/打包说明
├── install.sh                 一键安装脚本（复制到 ~/.trae/skills/）
├── references/                生成时要遵守的规范、合同与蓝图
│   ├── project-layout.md       目标工程目录树与文件职责
│   ├── response-contract.md    统一返回体与分页返回体约定
│   ├── api-spec.md             最小可运行 API 合同（login/me/info + router 基线）
│   ├── file-blueprints.md      关键文件实现要点（避免空壳）
│   ├── quality-bar.md          验收标准（可运行/连贯/安全/可用）
│   ├── implementation-checklist.md  交付前检查清单
│   └── default-schema.sql      默认数据库 schema（MySQL）
└── evals/                      评测用例与断言草案（用于回归验证）
    ├── evals.json
    └── assertion-drafts.md
```

## 质量标准

以 [quality-bar.md](file:///Users/luliming/Documents/trae_projects/Java_skill/springboot-api-scaffold/references/quality-bar.md) 作为最低验收标准：能编译、登录能出 token、受保护接口能读 token、错误统一返回、Swagger 可用、数据库字段命名与默认 schema 对齐。

