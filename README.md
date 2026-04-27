# campus-secondhand-platform（校园二手交易平台）

## 1. 项目定位

本仓库是主项目 **campus-secondhand-platform**，采用前后端分离架构：

- 后端：Spring Boot + MyBatis-Plus
- 前端：Vue 3 + Vite + Element Plus
- 数据库：MySQL

本仓库还引入了第二个项目“校园二手交易平台系统”的补充资料，作为**参考与增强来源**，而不是整库合并。补充资料主要用于：

- 扩展商品样例数据（可选导入）
- 补充商品图片素材
- 参考功能与部署文档

## 2. 目录结构

- `src/`：后端源码（控制器、服务、实体、配置）
- `vue/`：前端源码（页面、路由、样式）
- `sql/`：主库脚本与迁移脚本
- `files/`：本地文件资源（含补充商品图片）
- `docs/`：文档（含补充系统资料与迁移计划）
- `pom.xml`：后端 Maven 配置

## 3. 主项目与补充资料关系说明

- 主项目数据库基线：`sql/pro_secondhand.sql`
- 补充来源数据库脚本：`sql/migrations/second_hand_trading_source.sql`
- 补充图片目录：`files/supplement-campus-system/`
- 补充文档目录：`docs/supplement-campus-system/`

请注意：

1. 主项目仍以 `pro_secondhand` 结构为准；
2. 补充项目仅做“字段映射、数据借鉴、功能评估”；
3. 不直接覆盖 `sql/pro_secondhand.sql`，统一通过 `sql/migrations/*.sql` 增量处理。

## 4. 本地运行说明（后端）

### 4.1 环境要求

- JDK 24（与 `pom.xml` 保持一致）
- Maven 3.9+
- MySQL 8.0+

### 4.2 初始化数据库

1. 创建数据库：

```sql
CREATE DATABASE pro_secondhand CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 导入主库脚本：

```bash
mysql -uroot -p pro_secondhand < sql/pro_secondhand.sql
```

3. （可选）导入补充商品数据（如需）：

   第一步：复制补充图片到 `files` 根目录（保持原始图片不删除）

   Windows PowerShell：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/copy-supplement-images.ps1
```

   Linux/macOS：

```bash
bash scripts/copy-supplement-images.sh
```

   第二步：导入补充商品 SQL：

```bash
mysql -uroot -p pro_secondhand < sql/migrations/import_supplement_goods.sql
```

> 可选脚本仅用于新增补充分类/商品示例，不会替换主库脚本。

### 4.3 配置与启动

1. 修改 `src/main/resources/application.yaml` 中数据库连接：
    - `spring.datasource.url`
    - `spring.datasource.username`
    - `spring.datasource.password`
2. 在项目根目录启动后端：

```bash
mvn spring-boot:run
```

默认后端端口：`9090`。

## 5. 本地运行说明（前端）

进入前端目录并安装依赖：

```bash
cd vue
yarn install --frozen-lockfile || npm install
```

开发模式启动：

```bash
yarn dev || npm run dev
```

生产构建：

```bash
yarn build || npm run build
```

## 6. 数据迁移建议入口

请优先阅读：

- `docs/supplement-campus-system/data-migration-plan.md`

该文档说明了：

- 第二项目与主项目表/字段映射关系
- 哪些数据可直接迁移，哪些仅建议参考
- 用户/订单等隐私与交易数据的导入边界
- 图片资源接入建议

## 7. 本地完整启动检查

在项目根目录执行：

Windows：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/check-project.ps1
```

Linux/macOS：

```bash
bash scripts/check-project.sh
```

推荐的完整启动顺序：

1. 启动 MySQL。
2. 创建数据库 `pro_secondhand`。
3. 导入 `sql/pro_secondhand.sql`。
4. 复制补充图片到 `files/` 根目录。
5. 可选导入 `sql/migrations/import_supplement_goods.sql`。
6. 启动后端（`mvn spring-boot:run`）。
7. 启动前端（`cd vue && npm run dev`）。
8. 访问前端页面（默认 Vite 开发端口，一般为 `5173`）。

## 8. 安全与提交规范

- 不提交真实手机号、邮箱、密码、支付密钥、token。
- 不提交 `node_modules`、`target`、`dist`、日志、压缩包等产物。
- 不直接覆盖主库脚本和核心业务逻辑，优先通过增量文档与迁移脚本扩展。
