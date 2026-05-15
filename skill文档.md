# Spring Boot API Scaffold Skill 文件分析文档

> 本文档对 `springboot-api-scaffold` skill 包中所有文件的作用进行详细解析。

---

## 一、整体概览

该 skill 是一个面向 **Trae IDE（字节跳动 AI IDE）** 的可安装 AI 技能包，核心目标是让 AI 助手能够按照统一规范自动生成一套可运行的 Java 后端 API 脚手架项目。

### 技术栈
| 层次 | 技术选型 |
|------|---------|
| 框架 | Spring Boot 3.x |
| JDK | Java 17 |
| 构建工具 | Maven |
| 数据库 | MySQL 8+ |
| ORM | MyBatis Plus |
| 认证 | JWT Bearer Token |
| API 文档 | springdoc OpenAPI / Swagger UI |

### 文件目录结构
```
springboot-api-scaffold/
├── SKILL.md                    ← 核心：skill 主入口 & 生成工作流
├── INSTALL.md                  ← 安装指南
├── VERIFY.md                   ← 安装验证清单
├── RELEASE.md                  ← 版本发布说明
├── install.sh                  ← 快速安装脚本
└── references/（引用规范文件）
    ├── api-spec.md             ← API 接口契约
    ├── project-layout.md       ← 项目目录结构规范
    ├── file-blueprints.md      ← 各文件实现蓝图
    ├── response-contract.md    ← 统一响应结构规范
    ├── implementation-checklist.md ← 生成完成前检查清单
    ├── quality-bar.md          ← 质量验收标准
    └── default-schema.sql      ← 默认数据库 Schema
└── evals/（评估文件）
    ├── evals.json              ← 评测用例集
    └── assertion-drafts.md     ← 断言草稿集
```

---

## 二、各文件详细作用

---

### 1. `SKILL.md` — Skill 主入口（最核心文件）

**作用：** 这是整个 skill 的大脑，AI 助手通过读取它来了解"何时触发"以及"如何执行"生成任务。

#### 触发条件（When to use）
当用户请求满足以下任意一条时，AI 应激活本 skill：
- 需要新建 Java 后端 API 脚手架或 Starter 项目
- 需要带有分层架构的 Spring Boot 3 单体项目
- 请求包含登录/认证、MyBatis Plus、MySQL 或 Swagger
- 需要带有响应包装器、分页格式、异常处理和基础登录流程的标准化 API 项目

#### 核心工作流（10 步）
```
1. 确认目标目录（新建 or 适配已有项目）
2. 检查工作区，避免覆盖用户已有文件
3. 生成 Maven-based Spring Boot 3 项目（Java 17）
4. 添加所需依赖（web、validation、MySQL、MyBatis Plus、JWT、OpenAPI）
5. 创建分层包结构，实现用户登录和当前用户获取接口
6. 添加统一响应模型、分页模型、业务异常和全局异常处理器
7. 添加 JWT 配置、工具类和请求过滤器
8. 为 user、casbin_rule、router 三张表实现 Mapper/Entity/Service/Controller
9. 配置 application.yml + 多环境 profile 文件
10. 验证项目结构，条件允许时执行 Maven 构建
```

#### 生成规范约束
- 默认项目名：`backend-api`，包根路径：`com.example.api`
- API 统一响应格式必须为 `{code, message, data}`
- 分页响应的分页信息必须嵌套在 `data` 内部
- 必须使用 `jakarta.*` 命名空间（Spring Boot 3 兼容）
- 禁止使用 Swagger 2 依赖（只用 springdoc OpenAPI）

#### 最小可运行基线
下列内容缺少任何一项，scaffold 即视为**未完成**：
- 有效的 `pom.xml`（兼容 Spring Boot 3 依赖）
- 启动类（含 Mapper 扫描注解）
- `init.sql`（含 user、casbin_rule、router 三张表）
- `POST /api/auth/login` 登录接口
- `GET /api/users/me` 当前用户接口
- JWT 生成与解析
- 统一响应包装器和分页响应模型
- 全局异常处理（覆盖验证、业务、认证、通用异常）
- Swagger UI（支持 Bearer Token）
- `README.md`（含数据库初始化和启动说明）

---

### 2. `INSTALL.md` — 安装指南

**作用：** 面向用户的安装说明文档，指导如何将 skill 包部署到本地 IDE 环境。

#### 安装方式
| 方式 | 步骤 |
|------|------|
| **直接复制目录** | `cp -R springboot-api-scaffold ~/.trae/skills/` |
| **使用快速脚本** | `chmod +x install.sh && ./install.sh` |
| **从 zip 解压安装** | 解压后复制目录到 `~/.trae/skills/` |

#### 安装后的预期目录结构
```
~/.trae/skills/springboot-api-scaffold/
  SKILL.md
  INSTALL.md
  VERIFY.md
  RELEASE.md
  references/
  evals/
```

#### 触发示例 Prompt
文档列举了 3 条可用于触发该 skill 的中英文提示语，帮助用户快速验证安装是否生效。

---

### 3. `VERIFY.md` — 安装验证清单

**作用：** 安装完成后的逐步验证指南，确保 skill 正确加载并可触发。

#### 验证步骤
1. **检查文件** — 确认 `~/.trae/skills/springboot-api-scaffold` 目录存在，且包含关键文件
2. **重启/刷新** — 重启 IDE 或刷新 skill 列表
3. **冒烟测试** — 使用内置示例 prompt 触发 skill
4. **预期行为** — 明确列出 AI 应该响应的 7 项能力（Spring Boot 3、JWT、MyBatis Plus 等）
5. **排障指南** — 如果 skill 未触发，提供 5 条排查建议（文件夹名称、SKILL.md 存在性、重启、描述词匹配等）

---

### 4. `RELEASE.md` — 版本发布说明

**作用：** 说明当前 skill 包的发行内容、适用场景和版本管理建议。

#### 包含内容列表
- `SKILL.md`、`INSTALL.md`、`VERIFY.md`、`install.sh`
- `references/`（生成参考规范）
- `evals/`（评测用例）

#### 版本命名建议
```
v0.1.0 → 初始可安装草稿
v0.2.0 → 改进 evals 和打包
v1.0.0 → 验证的生产就绪版本
```

#### 分发方式
- 直接共享整个目录
- 手动打 zip 压缩包分发
- 放入版本控制系统，由用户复制到 `~/.trae/skills/`

---

### 5. `install.sh` — 快速安装脚本

**作用：** Shell 脚本，一键将当前 skill 目录安装到正确位置。

#### 脚本逻辑
```bash
set -euo pipefail                        # 严格模式：出错即退出
SCRIPT_DIR="$(cd ... && pwd)"           # 获取脚本所在目录
TARGET_DIR="${HOME}/.trae/skills/springboot-api-scaffold"

mkdir -p "${HOME}/.trae/skills"         # 确保目标父目录存在
rm -rf "${TARGET_DIR}"                  # 清除旧版本
cp -R "${SCRIPT_DIR}" "${TARGET_DIR}"  # 复制整个 skill 目录

echo "Installed skill to: ${TARGET_DIR}"
```

**关键设计：** 每次安装都会先删除旧目录再重新复制，确保安装的是最新版本，不存在残留文件问题。

---

### 6. `references/api-spec.md` — API 接口契约规范

**作用：** 定义 AI 生成代码时必须遵守的最小 API 接口规范，是生成代码时的"合同"。

#### 基础路径
| 模块 | 路径前缀 |
|------|---------|
| 认证相关 | `/api/auth` |
| 用户信息 | `/api/user` |
| 路由管理 | `/api/router` |

#### 必须实现的接口

**`POST /api/auth/login`**
- 接受 username + password，验证用户存在且启用
- 成功返回 JWT Token + 脱敏用户信息
- 需处理失败场景：用户名不存在、密码错误、账号禁用、参数校验失败

**`GET /api/auth/me`**
- 从 `Authorization: Bearer <token>` 读取 JWT
- 返回当前登录用户的公开信息
- 无效 Token 返回 `{"code": 401, "message": "Unauthorized", "data": null}`

**`GET /api/user/info`**
- 与 `/api/auth/me` 意图相同，作为另一个受保护端点

**Router CRUD 接口（均需 Bearer 认证）**
- `POST /api/router` — 创建路由
- `PUT /api/router/{id}` — 更新路由
- `DELETE /api/router/{id}` — 软删除（设置 `delete_at`）
- `GET /api/router/{id}` — 获取路由详情
- `GET /api/router/page?page=1&pageSize=10&...` — 分页查询

#### DTO/VO 约束
- `LoginDTO`：username 和 password 必须有校验注解
- `UserVO`：**绝对不能包含 password 字段**

---

### 7. `references/project-layout.md` — 项目目录结构规范

**作用：** 定义生成项目的标准目录树和每个文件的职责描述，AI 必须按此结构生成文件。

#### 标准目录树
```
backend-api
├── pom.xml
├── README.md
└── src/main/java/com/example/api
    ├── ApiApplication.java
    ├── common/
    │   ├── ApiResponse.java
    │   ├── ErrorCode.java
    │   └── PageResponse.java
    ├── config/
    │   └── JwtConfig.java
    ├── controller/
    │   └── UserController.java
    ├── dto/
    │   └── LoginDTO.java
    ├── entity/
    │   └── User.java
    ├── exception/
    │   ├── BusinessException.java
    │   └── GlobalExceptionHandler.java
    ├── mapper/
    │   └── UserMapper.java
    ├── openapi/
    │   └── OpenApiConfig.java
    ├── security/
    │   ├── JwtFilter.java
    │   └── JwtUtil.java
    ├── service/
    │   ├── UserService.java
    │   └── impl/UserServiceImpl.java
    └── vo/
        └── UserVO.java
└── src/main/resources
    ├── application.yml
    ├── db/init.sql
    └── mapper/UserMapper.xml
```

每个文件都有明确的职责描述，例如：
- `JwtFilter.java`：读取 Bearer Token、验证、存储当前用户上下文
- `GlobalExceptionHandler.java`：异常到响应的映射处理
- `OpenApiConfig.java`：OpenAPI 元数据和 Bearer Auth Scheme 配置

---

### 8. `references/file-blueprints.md` — 各文件实现蓝图

**作用：** 对每一个需要生成的文件给出具体的实现期望，防止生成"空壳占位类"。

#### 关键蓝图要点

**`ApiResponse<T>`**
- 必须包含 `code`、`message`、`data` 三个字段
- 必须提供 `success()`、`success(data)`、`failure(code, message)` 工厂方法

**`PageResponse<T>`**
- 必须包含 `items`、`total`、`page`、`pageSize`
- 内部不得有额外的状态字段

**`ErrorCode`**
- 至少覆盖：SUCCESS、BAD_REQUEST、UNAUTHORIZED、SYSTEM_ERROR、LOGIN_FAILED

**`JwtUtil`**
- 从 userId + username 生成 Token
- 解析 Token Claims
- 验证过期时间
- 兼容 JJWT on Java 17

**`JwtFilter`**
- 跳过公开路径（login、Swagger 相关路径）
- 无效 Token 返回统一 JSON 错误（不是 HTML 页面）

**`User` 实体字段映射**
| Java 字段 | DB 列名 |
|-----------|---------|
| `nickName` | `nick_name` |
| `createAt` | `create_at` |
| `updateAt` | `update_at` |
| `deleteAt` | `delete_at` |

**`application.yml` 配置要求**
- 公共配置：`server.port`、`spring.profiles.active`、`mybatis-plus.*`、`jwt.*`
- 数据源配置：必须拆分到各 profile 文件（不得写在主配置里）

**Profile 文件策略**
```
application-test.yml    ← 提交到 git ✅
application-dev.yml     ← 不提交（gitignore）❌
application-local.yml   ← 不提交（gitignore）❌
application-prod.yml    ← 不提交，改用环境变量 ❌
```

**`README.md` 必须包含**
- 启动前提条件
- 数据库初始化步骤
- 示例 login 请求
- Swagger URL
- Bearer Token 使用说明
- 演示账号密码（或安全警告）

---

### 9. `references/response-contract.md` — 统一响应结构规范

**作用：** 定义 API 响应的标准形状，所有接口必须遵守，保证一致性。

#### 普通响应
```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

#### 分页响应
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

#### 明确禁止
- 不得在顶层添加额外字段（如 `timestamp`、`success`、`error`）
- 分页信息必须在 `data` 内部，不得并排在顶层
- 失败响应的 `data` 设为 `null` 或简单结构化对象

---

### 10. `references/implementation-checklist.md` — 生成完成前检查清单

**作用：** AI 在声称"脚手架生成完毕"之前，必须逐项核对的完整检查清单。

#### 检查维度（7 大类）

| 维度 | 关键检查项 |
|------|-----------|
| **依赖与构建** | pom.xml 使用 Spring Boot 3 + Java 17；所有依赖兼容 Jakarta 包 |
| **结构** | 项目名/包名符合规范；文件和目录匹配 project-layout.md |
| **认证流程** | 登录接口存在；JWT 生成存在；保护端点存在；无效 Token 返回统一错误 |
| **数据层** | User 实体与 default-schema.sql 对应；init.sql 含三张表；Router 实体和 Mapper 存在 |
| **API 契约** | 统一响应包装器；分页模型；全局异常处理；404 返回 404 格式响应（不是 500）|
| **文档与启动** | OpenAPI 配置；application.yml 含公共配置；README 含启动步骤 |
| **最终核验** | 包名一致；无 `javax.*` 导入；Mapper 扫描配置正确；字段命名不得被替换 |

#### 关键防错规则
- 路径 `/api/auth/codes` 不应被 `{id}` handler 匹配变成 500（需要限制 `{id:\\d+}` 为纯数字）
- Router CRUD 端点必须存在且能编译：POST/PUT/DELETE/GET + 分页

---

### 11. `references/quality-bar.md` — 质量验收标准

**作用：** 定义 scaffold 是否达到"可交付"标准的最低质量门槛。

#### 四大质量维度

**必须可运行**
- 填入 MySQL 连接信息后可编译
- 包名和文件路径一致
- 使用 Spring Boot 3 兼容的 `jakarta.*` 包

**必须内聚一致**
- 生成的代码不是一堆空类
- Controller → Service → Mapper → Entity 各层连通
- 登录接口真的能生成 Token
- 保护端点真的能读取 Token 中的用户信息
- User 实体与数据库字段一致
- 不存在路径的 API 返回 404（不是 500）

**必须具备安全基线**
- 响应不暴露密码字段
- JWT Secret 外部化到配置文件
- 公开路径和保护路径清晰分离
- 无效 Token 返回 JSON（不是 HTML 错误页）

**必须对团队有用**
- README 告诉新开发者如何启动
- init.sql 含三张默认表
- Swagger 文档包含 Bearer Auth 指引
- 响应契约符合规范
- Router CRUD + 分页接口存在

#### 必须避免的失败模式
- 只生成目录树而无实现
- 混用 Swagger 2 库
- 使用 `javax.validation.*`（Boot 3 不兼容）
- 返回含密码的原始实体
- JWT 代码无任何过滤器拦截路径
- 分页字段放在顶层而不是 `data` 内
- 将 `nick_name` 改成 `nickname`，`create_at` 改成 `create_time`（字段命名必须严格一致）

---

### 12. `references/default-schema.sql` — 默认数据库 Schema

**作用：** 定义生成的 `init.sql` 必须使用的标准数据库表结构，AI 不得自行更改列名或结构。

#### 三张表定义

**`user` 表**
```sql
create table user (
    id        int auto_increment,
    username  varchar(120) not null,
    password  varchar(64),
    note      varchar(255),
    nick_name varchar(120),        -- 注意：不是 nickname
    status    tinyint default 1,   -- 1:启用 2:禁用
    create_at timestamp,           -- 注意：不是 create_time
    update_at timestamp,
    delete_at timestamp,
    primary key (id, username)
) charset = utf8mb4;
```

**`casbin_rule` 表**（权限规则，为 RBAC 扩展预留）
```sql
create table casbin_rule (
    ptype varchar(10),
    v0~v5 varchar(256)             -- 6 个策略参数列
);
```

**`router` 表**（前端路由管理）
```sql
create table router (
    id        int auto_increment primary key,
    path      varchar(20),
    name      varchar(20),
    redirect  varchar(50),
    title     varchar(30),
    icon      varchar(100),
    component varchar(100),
    parent    int,
    orderNo   int,
    status    tinyint(1),
    create_at timestamp,
    update_at timestamp,
    delete_at timestamp
);
```

---

### 13. `evals/evals.json` — 评测用例集

**作用：** 定义三个标准评测场景，用于测试 skill 是否正确理解并执行生成任务。

#### 评测场景

| ID | 场景描述 | 核心验证点 |
|----|---------|-----------|
| 1 | 默认 `backend-api` 生成 | 完整 Maven 脚手架，含 JWT、统一响应、OpenAPI、init.sql（三张表） |
| 2 | 自定义包名（`com.acme.admin`）和项目名（`admin-api`） | 包名一致性，字段命名规范（nick_name、create_at 等不变） |
| 3 | 团队友好型 starter | README 完整，init.sql 含三表，Swagger Bearer 配置，代码清晰 |

每个用例包含：`id`、`prompt`（中文提示词）、`expected_output`（期望输出描述）、`files`（附带文件列表）。

---

### 14. `evals/assertion-drafts.md` — 断言草稿集

**作用：** 对每个评测场景列出具体的断言条件，用于自动化或人工评估 AI 输出质量。

#### 按评测分组的断言

**Eval 1（默认 backend-api）**
- 生成 `backend-api/pom.xml`，使用 Spring Boot 3 + Java 17
- 标准分层包结构（`com.example.api`）
- 包含 ApiResponse、PageResponse、BusinessException、GlobalExceptionHandler
- 包含 `POST /api/auth/login` 和 Token 用户信息接口
- 包含 JWT Config、Util、Filter
- 包含 application.yml、init.sql、UserMapper.xml、README.md
- init.sql 含 user、casbin_rule、router 三表
- User 映射遵循 nick_name、create_at 等命名

**Eval 2（自定义项目名/包名）**
- 使用 `admin-api` 项目名
- 全程使用 `com.acme.admin` 包名
- 分页字段：items、total、page、pageSize

**Eval 3（团队友好型）**
- README 含启动、DB 初始化、Swagger、Token 使用说明
- Swagger 配置含 Bearer Token 支持
- 无空占位实现
- 响应对象不暴露 password 字段

**跨评测失败检查（红线）**
- 不使用 Swagger 2 依赖
- 不使用 `javax.validation.*`（Spring Boot 3 不兼容）
- 保护端点不因疏漏变成无认证访问
- 错误返回统一 JSON，不返回 HTML 框架默认错误页
- 字段命名不被静默替换（`nick_name` → `nickname` 等变更不允许）

---

## 三、文件协作关系图

```
SKILL.md（总调度）
    │
    ├── 读取 ──► project-layout.md     生成哪些文件？目录结构如何？
    │
    ├── 读取 ──► api-spec.md           要实现哪些 API 接口？请求/响应长什么样？
    │
    ├── 读取 ──► file-blueprints.md    每个文件的具体实现要求是什么？
    │
    ├── 读取 ──► response-contract.md  响应体格式约束
    │
    ├── 读取 ──► default-schema.sql    数据库表结构（字段名不可改）
    │
    ├── 读取 ──► quality-bar.md        生成完成的验收标准
    │
    └── 读取 ──► implementation-checklist.md  生成前逐项核对清单

evals.json + assertion-drafts.md  ←  用于测试 SKILL.md 是否执行正确

INSTALL.md + VERIFY.md + install.sh ← 面向用户：安装和验证
RELEASE.md                          ← 面向维护者：版本管理
```

---

## 四、设计亮点总结

1. **完整的防退化机制**：通过 `quality-bar.md`、`implementation-checklist.md` 和 `assertion-drafts.md` 三层防护，避免 AI 生成不完整或低质量代码。

2. **字段命名强制一致**：多个文件重复强调 `nick_name`、`create_at` 等字段命名不得被替换，这是因为 AI 容易"自作主张"修改为更常见的命名约定。

3. **安全最佳实践内置**：密码不暴露、JWT Secret 外部化、配置分 profile 管理、敏感配置文件 gitignore，都已内置到规范中。

4. **多环境配置分离**：只有 `application-test.yml` 提交到 Git，其他环境配置文件通过 `.gitignore` 隔离，避免敏感信息泄露。

5. **路径冲突防护**：明确要求 `{id}` 路径参数限制为 `\d+`（纯数字），防止 `/api/auth/codes` 这类路径被错误匹配为 ID 参数导致 500 错误。

6. **评测驱动设计**：包含完整的 evals 体系，可以对 skill 生成质量进行量化评测，支持持续改进。
