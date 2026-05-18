# POETIZE Server 后端文档

## 项目概览
- 项目名称：POETIZE 最美博客后端
- 技术框架：Spring Boot 2.7、MyBatis-Plus、MySQL、Druid、Lombok、Hutool、Fastjson、Spring Mail、T-io WebSocket（IM 可选）、七牛云存储（可选）
- 模块结构：`poetize-server` 为 Maven 多模块项目，业务模块在 `poetry-web`

## 环境要求
- JDK `1.8+`
- Maven `3.6+`
- MySQL `5.7+` 或 `8.0+`
- 可选：已注册的七牛云账号与存储桶

## 快速开始
1. 创建数据库
   - 新建 MySQL 数据库：`poetize`
   - 导入初始化脚本：`poetize-server/sql/poetize.sql`
2. 配置数据库连接
   
   ​        修改poetize-server/poetry-web/src/main/resources/application.yml中的测试环境，如果发布服务器请切换生产环境
3. 启动项目（任选其一）
   - 开发模式：在 `poetize-server` 目录执行（idea使用右上角的构建）
     ```bash
     启动路径：\poetize-master\poetize-server\poetry-web\src\main\java\com\ld\poetry\PoetryApplication.java
     ```
   - 生产模式：打包并运行
     ```bash
     mvn clean package -DskipTests
     java -jar poetry-web/target/poetize-server.jar
     ```

## 运行配置
- 端口与线程：`server.port=8080`，Tomcat 线程与连接数在 `application.yml` 可调（`application.yml:3-7`）
- 文件上传：单文件与请求大小限制（`application.yml:20-22`）
- MyBatis-Plus：
  - 分页插件与 Mapper 扫描（`poetry-web/src/main/java/com/ld/poetry/config/MybatisPlusConfig.java:1`）
  - XML Mapper 路径（`application.yml:9-16`）
- 跨域设置：全局允许（`poetry-web/src/main/java/com/ld/poetry/config/CorsConfig.java:1`）
- 访问记录与基础过滤：`PoetryFilter`（`poetry-web/src/main/java/com/ld/poetry/config/PoetryFilter.java:18`）

## 动态参数与配置中心
- 启动时从数据库加载系统参数到 Spring 环境变量：
  - `poetry-web/src/main/java/com/ld/poetry/config/CustomEnvironmentPostProcessor.java:32`
  - 表：`sys_config`（键值会注入为 `config_key=config_value`）
- 常用键：
  - 存储类型：`store.type`（`local` 或 `qiniu`）
  - 本地存储：`local.enable`、`local.uploadUrl`、`local.downloadUrl`
  - 七牛云：`qiniu.enable`、`qiniu.accessKey`、`qiniu.secretKey`、`qiniu.bucket`、`qiniuUrl`
  - 邮件：`spring.mail.username`、`mail.enable`；SMTP 基本参数于 `application.yml:24-37`
  - 菜单与资源前缀：`bar.menu.show`、`webStaticResourcePrefix`
  - IM 聊天：`im.enable`

## 文件存储与上传
- 抽象接口：`StoreService`；根据 `store.type` 动态选择
- 七牛云：
  - 启用条件：`qiniu.enable=true`
  - 关键类：`poetry-web/src/main/java/com/ld/poetry/utils/storage/QiniuUtil.java:1`
  - 运行所需参数通过 `sys_config` 注入（`accessKey`、`secretKey`、`bucket`、`downloadUrl`）
  - 上传凭证接口：`GET /qiniu/getUpToken`（`QiniuController.java:28`）
- 本地存储：`LocalUtil`（`poetry-web/src/main/java/com/ld/poetry/utils/storage/LocalUtil.java:1`）

## 邮件通知
- SMTP 示例为 QQ 邮箱（`application.yml:24-37`）
- 邮件启用状态由 `sys_config.mail.enable` 控制
- 验证码与订阅模板由 `sys_config` 提供

## 即时通讯（IM，可选）
- 组件：`T-io WebSocket`
- 启用条件：`im.enable=true`（注入后由 `TioWebsocketStarter` 管理）
- 入口：`poetry-web/src/main/java/com/ld/poetry/im/websocket/TioWebsocketStarter.java:1`

## 主要接口示例
- 用户相关（`poetry-web/src/main/java/com/ld/poetry/controller/UserController.java:26`）
  - 登录：`POST /user/login`（表单参数：`account`、`password`、`isAdmin`）
  - Token 登录：`POST /user/token`
  - 退出：`GET /user/logout`
  - 获取验证码：`GET /user/getCode`（登录态）
- 文章（`poetry-web/src/main/java/com/ld/poetry/controller/ArticleController.java:30`）
  - 保存：`POST /article/saveArticle`（登录态）
  - 更新：`POST /article/updateArticle`（登录态）
  - 删除：`GET /article/deleteArticle?id=...`（登录态）
  - 列表：`POST /article/listArticle`（分页 `BaseRequestVO`）
  - 详情：`GET /article/getArticleById?id=...`
- 资源（`poetry-web/src/main/java/com/ld/poetry/controller/ResourceController.java:33`）
  - 上传：`POST /resource/upload`（`multipart/form-data`）
  - 保存元信息：`POST /resource/saveResource`
  - 删除：`POST /resource/deleteResource`
  - 表情包：`GET /resource/getImageList`
- 七牛凭证（`QiniuController.java:28`）
  - `GET /qiniu/getUpToken?key=文件名`

## 目录结构（关键位置）
- `poetize-server/pom.xml` 项目父 POM（`spring-boot-dependencies`、`mybatis-plus` 等）
- `poetry-web/pom.xml` 子模块 POM（打包产物名 `poetize-server`）
- `poetry-web/src/main/resources/application.yml` 应用配置
- `poetry-web/src/main/java/com/ld/poetry/controller` REST 接口
- `poetize-server/sql/poetize.sql` 数据库初始化脚本

## 部署建议
- 数据库与对象存储（七牛）放置在安全网络，严禁提交密钥到版本库
- 生产建议通过 `sys_config` 管理敏感参数，并限制私有项的对外查询
- 前端通过反向代理映射 `/api -> 后端 8080`（详见前端文档）

## 常见问题
- 启动失败：检查 `application.yml` 数据库连接与库是否存在；确认已导入 `poetize.sql`
- 上传失败：确认 `store.type` 与对应 `sys_config` 是否完整，七牛是否启用且密钥正确
- 邮件失败：检查邮箱账户、授权码、SMTP 端口与 SSL 配置

## 许可证
- 见根目录 `LICENSE`

