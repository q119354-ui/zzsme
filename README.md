# 个人作品集（四页静态站）

课堂作品：四个独立 HTML 页面 + 一份共用样式表，每页都能跳到其他任意一页。

## 文件结构

```
index.html      首页与个人简介摘要
about.html      个人介绍与学习经历
projects.html   项目作品与说明
contact.html    公开邮箱与 GitHub 链接
assets/style.css 四页共用样式
assets/favicon.svg
serve.sh / stop.sh 本地服务脚本
```

## 本地运行

```bash
cd /root/workspace/portfolio
./serve.sh          # 后台常驻，挂掉自动重启
# 或者前台跑：
python3 -m http.server 8080
```

打开 <http://127.0.0.1:8080>（同一局域网的电脑用 `http://<手机IP>:8080`）。

停止：`./stop.sh`

## 部署到 GitHub Pages

仓库：<https://github.com/q119354-ui/zzsme>

1. 仓库 → `Settings` → `Pages`
2. `Source` 选 `Deploy from a branch`
3. `Branch` 选 `main`，目录选 `/ (root)` → `Save`
4. 等 1 分钟，打开 <https://q119354-ui.github.io/zzsme/>

之后更新代码：`GH_TOKEN=<token> bash publish.sh q119354-ui/zzsme`

## 换成自己的信息

| 要改的地方 | 位置 |
| --- | --- |
| 名字 / 昵称 | 每页 `.brand`、`h1`、`.portrait .name` 里的 `q119354-ui` |
| 邮箱 | `contact.html` 里的 `q119354-ui@users.noreply.github.com`（两处：显示文本 + `mailto:` 链接） |
| GitHub | 四页页脚和 `contact.html` 里的 `https://github.com/q119354-ui` |
| 学习经历 | `about.html` 里的 `.timeline` |
| 项目 | `projects.html` 里的三个 `.card.project` |

## 和宠物站（PawPal）的关联

作品集首页和作品页都放了 PawPal 的直达入口，点「打开宠物站」直接新标签打开 <http://127.0.0.1:3000>。
页面底部脚本会用一次 `no-cors` 请求探测本机 3000 端口，用徽章显示「本地运行中 / 本地未启动」。

宠物站要单独跑起来：

```bash
cd ../pawpal && npm run serve:local   # 后台常驻，3000 端口
```

## 对照作业要求

- ✅ 四个独立 `.html` 文件，不是一个页面的四个区块
- ✅ 每页顶部导航都能到达其他三页
- ✅ `assets/style.css` 四页共用
- ✅ 首页摘要 / 关于页经历 / 作品页说明 / 联系页邮箱与 GitHub
