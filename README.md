# ZAHL UI 前端文档

## 项目概览
- 项目名称：ZAHL 最美博客前端
- 技术框架：Vue 2.x、Vue Router、Vuex、Element-UI、Axios、Markdown-it、mavon-editor
- 开发工具：Vue CLI 4
- 静态资源：`public/assets` 与 `public/live2d-api`（Live2D 可选）

## 环境要求
- Node.js `14+`（建议 `16/18`，如遇 OpenSSL 兼容问题已在脚本中处理）
- npm `6+`

## 快速开始
```bash
npm install
npm run serve
```
- 启动后默认地址：`http://localhost:81`
- 后端默认地址：`http://localhost:8080`

## 开发与构建
- 可用脚本（`ZAHL-ui/package.json:5-9`）
  - 开发：`npm run serve`
  - 构建：`npm run build`
  - 代码检查：`npm run lint`
- 端口与代理（`ZAHL-ui/vue.config.js:4-26`）
  - 开发端口：`81`
  - 代理到后端：`/api`、`/im` → `http://localhost:8080`，并重写去掉前缀
- Gzip 压缩：生产构建启用 `compression-webpack-plugin`

## 接口域名与客户端配置
- Axios 基础域名（`ZAHL-ui/src/utils/request.js:9`）
  - `axios.defaults.baseURL = constant.baseURL`
- 运行时常量（`ZAHL-ui/src/utils/constant.js:1`）
  - 开发环境：
    - `baseURL: http://localhost:8080`
    - `webURL: http://localhost:81`
  - 生产环境：
    - `baseURL: <当前域名>/api`
    - `webURL: <当前域名>`
- 登录态与跳转：
  - 服务端返回 `code=300` 时，清空本地 Token 并跳转用户页（`request.js:23-31`）

## 主要功能模块
- 全局请求封装（`src/utils/request.js`）
  - `get/post/upload/uploadQiniu` 四类方法
  - 自动注入 `Authorization`（`userToken/adminToken`）
- 页面与路由：`src/router`、`src/views`
- 状态管理：`src/store`
- Markdown 编辑器：`mavon-editor`
- 组件库：`element-ui`

## 项目结构（关键位置）
- `ZAHL-ui/public` 静态资源与 Live2D 模型
- `ZAHL-ui/src/utils/constant.js` 运行时常量与环境切换
- `ZAHL-ui/src/utils/request.js` Axios 实例与拦截器
- `ZAHL-ui/vue.config.js` 开发服务与代理配置
- `ZAHL-ui/LIVE32D.md` Live2D 使用说明

## 部署
- 构建产物：`npm run build` 后生成 `dist/`
- 推荐通过 Web 服务器（Nginx 等）部署，示例：
```nginx
server {
  listen 80;
  server_name your.domain;

  root /path/to/dist;
  index index.html;

  location / {
    try_files $uri $uri/ /index.html;
  }

  # 前端调用后端服务统一走 /api
  location /api {
    proxy_pass http://127.0.0.1:8080;
  }
  # IM 服务（如启用）
  location /im {
    proxy_pass http://127.0.0.1:8080;
  }
}
```
- 生产环境下 `constant.baseURL` 指向 `/<api>` 前缀，需与反向代理一致

## 常见问题
- 跨域问题：开发环境通过 `vue.config.js` 代理解决；生产环境建议统一以 `/api` 反代后端
- OpenSSL 报错：脚本已设置 `NODE_OPTIONS=--openssl-legacy-provider`
- 登录跳转异常：检查浏览器本地 `userToken/adminToken` 与后端 300 状态处理

## 许可证
- 见根目录 `LICENSE`

