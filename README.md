# 蜗牛猫源（迷你猫源修改版）

单文件 Node.js TVBox 爬虫服务。原始脚本来自 `https://xiaosage.361123.xyz/index.js`，此仓库已做以下改动：

- 把脚本和 59 个内嵌模块里的中文“潇洒”“潇洒哥”改成“蜗牛”（共 18 处，剩余 0 处）。
- 把拆出的内嵌模块和依赖重新嵌回 `index.js`，可直接运行，不再依赖外部 npm 包。
- 清除了反混淆后残留的 112 处解码器别名赋值，脚本可正常启动。
- 适配公网/反向代理部署：
  - `/config` 输出的 `sites[].api` 自动补全为当前访问域名 + `/spider/...` 的绝对地址。
  - 配置中心 / 二维码 / 网盘代理基础地址优先读取 `PUBLIC_URL`，其次自动识别 Render / Railway / Koyeb / Fly 环境变量和请求的 `Host`、`X-Forwarded-Proto`。
  - 支持 `DATA_FILE`、`DATA_DIR` 指定数据文件位置；支持 `MINI_MIRROR=0` 关闭 8888/9988/9977 兼容端口镜像；支持 `DANMU_SERVERS` 覆盖弹幕中转站。

## 部署到 Render（推荐）

1. 打开 Render → New → Web Service（或 New → Blueprint），连接本仓库 `woniuxs/woniu-cat-spider`。
2. 运行环境选 Node，Build Command 填 `npm install`，Start Command 填 `node index.js`，Instance Type 选 Free。
3. 环境变量：
   - `MINI_MIRROR=0`（关闭多余兼容端口，`render.yaml` 已自带）
   - `PUBLIC_URL` 可选，填你的自定义域名，例如 `https://spider.5209426.xyz`；用平台默认域名时可以不填。
4. 部署完成后访问：
   - `https://<服务名>.onrender.com/check`，返回 `{"run":true}` 表示正常。
   - `https://<服务名>.onrender.com/config`，TVBox 订阅配置（`api` 已经是绝对地址）。
   - `https://<服务名>.onrender.com/website`，配置中心。
   - `https://<服务名>.onrender.com/homepage`，首页入口。

## 部署到 Railway

1. New Project → Deploy from GitHub repo → 选 `woniu-cat-spider`。
2. Railway 会自动识别 `package.json`，使用 `npm start` 启动。
3. 在 Settings → Networking → Generate Domain 生成默认域名；之后可在 Custom Domain 绑定 `spider.5209426.xyz`。

## 使用 Docker

```bash
docker build -t woniu-cat-spider .
docker run -d -p 8888:8888 -e DATA_DIR=/data -v spider-data:/data woniu-cat-spider
```

## 环境变量说明

| 变量 | 说明 |
|---|---|
| `PORT` | 监听端口，Render/Railway 自动注入；本地默认 8888 |
| `MINI_HOST` | 监听地址，默认 `0.0.0.0` |
| `PUBLIC_URL` | 对外访问地址（带 `https://`），反向代理或自定义域名时填，留空自动识别 |
| `DATA_FILE` | 数据文件完整路径，例如 `/data/default.db.json` |
| `DATA_DIR` | 数据目录，文件为其下的 `default.db.json` |
| `MINI_MIRROR` | 设为 `0` 关闭 8888/9988/9977 兼容端口转发 |
| `DANMU_SERVERS` | 自定义弹幕 API，多个用英文逗号分隔；不填使用内置默认 |
| `MINI_CACHE_TTL_MS` | 结果缓存时间（毫秒），默认 1 小时 |
| `MINI_CACHE_REFRESH_MS` | 缓存刷新时间（毫秒），默认 5 分钟 |

## 注意

- Render 免费实例一段时间没人访问会休眠，首次唤醒会慢十几秒；免费实例的文件系统是临时的，重新部署或重启后 `default.db.json` 里的网盘登录状态会丢失。需要长期保存请挂载磁盘并设置 `DATA_DIR=/data`（或 `DATA_FILE=/data/default.db.json`）。
- `/website` 是网盘登录和配置页面，公网部署后知道地址的人都能打开，建议不要公开传播，后续可自行加访问验证。
- 弹幕默认使用脚本原作者的两个中转站，如果失效可通过 `DANMU_SERVERS` 换成自己的弹幕 API。
