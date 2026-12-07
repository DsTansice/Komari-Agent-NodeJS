# Komari-Agent-NodeJS
Komari-Agent-NodeJS is a Komari monitoring agent written in Node.js. It is suitable for any environment where the execution of binary probes is restricted, yet Node.js can be run.

Komari-Agent-NodeJS 是一个使用 NodeJS 语言编写的 Komari 监控 Agent，适用于限制执行二进制探针但是能跑NodeJS的任何环境！



# 使用说明
支持配置环境变量或直接在脚本中修改参数运行，并同时兼容不同版本的 Komari 服务端：

**此版本为去除终端的版本，适用于一些无法编译PTY依赖的环境**

- **v1 版本**：适用于旧版 Komari 服务端。
- **v2 版本**：适用于 Komari 1.5.1 及以上服务端。

## 最简单使用方法
v1版本：使用请修改**72行**主控网址及**73行**Token参数，当然也可以环境变量里设置

v2版本：使用请修改**69行**主控网址及**70行**Token参数，当然也可以环境变量里设置

KOMARI_HTTP_SERVER || '改成你的主控端网站'

KOMARI_TOKEN || '改成你的Token'


## 命令行选项

| 参数 | 描述 |
|------|------|
| `--http-server <url>` | **服务器地址**（必须）。也可通过环境变量 `KOMARI_HTTP_SERVER` 设置 |
| `--token <token>` | **认证令牌**（必须）。也可通过环境变量 `KOMARI_TOKEN` 设置 |
| `--interval <sec>` | 实时数据上报间隔，单位为秒（默认：`1.0`）。可通过 `KOMARI_INTERVAL` 设置 |
| `--log-level <level>` | 日志级别：<br>0 = 关闭 Debug 日志<br>1 = 基本信息<br>2 = WebSocket 传输<br>3 = 远程执行日志<br>4 = 网络统计日志<br>5 = 磁盘统计日志 |
| `--disable-web-ssh` | 禁用远程命令执行 |
| `--help` | 显示帮助信息 |

## 环境变量配置

| 环境变量 | 说明 | 默认值 |
|----------|------|--------|
| `KOMARI_HTTP_SERVER` | 服务器地址（与 `--http-server` 参数对应） | 空字符串 |
| `KOMARI_TOKEN` | 认证令牌（与 `--token` 参数对应） | 空字符串 |
| `KOMARI_INTERVAL` | 实时数据上报间隔（秒）（与 `--interval` 参数对应） | `1.0` |
| `KOMARI_RECONNECT_INTERVAL` | WebSocket 重连间隔（秒） | `5` |
| `KOMARI_LOG_LEVEL` | 日志级别（与 `--log-level` 参数对应） | `0` |
| `KOMARI_DISABLE_REMOTE_CONTROL` | 是否禁用远程命令执行（`true` 表示禁用） | `false` |

## Docker 部署

Docker 镜像默认运行 v1 协议的 `index.js`，并默认关闭远程命令执行。准备 Docker 和 Docker Compose 后，在项目目录创建 `.env` 文件：

```env
KOMARI_HTTP_SERVER=https://你的Komari服务端地址
KOMARI_TOKEN=你的Agent令牌
KOMARI_AGENT_SCRIPT=index.js
```

构建并启动：

```sh
docker compose up -d --build
```

查看日志或停止：

```sh
docker compose logs -f
docker compose down
```

`KOMARI_AGENT_SCRIPT` 用于选择协议版本：`index.js` 为 v1（默认），`index-v2.js` 为 v2，适用于 Komari 1.5.1 及以上服务端。在第三方 Docker 平台部署时，将环境变量 `KOMARI_AGENT_SCRIPT` 设为 `index-v2.js` 即可运行 v2；Compose 部署则将 `.env` 中的值改为 `KOMARI_AGENT_SCRIPT=index-v2.js`，然后运行 `docker compose up -d`。如确实需要远程命令执行，可设置 `KOMARI_DISABLE_REMOTE_CONTROL=false`；容器以非 root 用户运行，因此远程命令权限有限。容器内采集的系统资源数据通常反映容器自身，而非宿主机。


# 关于作者 About
作者博客：https://www.076666.xyz

<div style="display: inline-block; text-align: center; padding: 16px; border: 1px solid #e0e0e0; border-radius: 8px; background: #fafafa;">
  <img src="https://cdn.jsdelivr.net/gh/DsTansice/Komari-Agent-NodeJS@main/image.png" width="180" style="display: block; border-radius: 4px;" alt="赞助项目发展">
  <p style="margin: 12px 0 0 0; color: #333; font-size: 14px; font-weight: 500;">微信扫码赞赏</p>
  <p style="margin: 4px 0 0 0; color: #999; font-size: 12px;">感谢您的支持 ❤️</p>
</div>

# TG频道和群组 CHANNEL GRUOP
玖玖の日常频道：https://t.me/jiujiuLife

玖玖の小窝群组：https://t.me/jiujiuHome
