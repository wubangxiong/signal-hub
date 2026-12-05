# 信号中枢 · Signal Hub

一个纯前端的实时量化信号引擎 + 策略排行演示页。**纯前端、零后端、零依赖安装**，下载即可运行。

## 一、快速运行（三选一）

### 方式 0：在线直接看
<https://wubangxiong.github.io/signal-hub/>

### 方式 1：双击启动（Windows，推荐）
双击 `启动演示.bat`，会自动起本地服务并打开浏览器（需要系统自带 PowerShell，无需安装其他软件）。

也可以直接双击 `index.html` 用浏览器打开，效果一致。

### 方式 2：本地服务器
在项目目录打开终端，运行：

```bash
python -m http.server 8000
```

然后浏览器访问：<http://localhost:8000>

> 没有 Python？也可以用 Node.js：
>
> ```bash
> npx serve .
> ```

## 二、配置你的 DeepSeek API Key（AI 功能必需）

AI 策略生成、热点事件推演等功能依赖 DeepSeek 大模型，**需要填入你自己的 API Key**（本项目不内置任何 Key）：

1. 打开 <https://platform.deepseek.com> 注册并创建 API Key（格式 `sk-...`）
2. 打开页面后，点击右下角「⚙ API 设置」
3. 粘贴你的 Key，点击「保存并使用」

> Key 只保存在你本地浏览器（localStorage），不会上传到任何服务器。

## 三、让 AI 助手（豆包 / TraeCode 等）帮你一键部署

把下面这段话直接发给你的 AI 助手，它就能自动帮你部署到本机：

> 请把本项目（signal-hub）上传到你自己的 GitHub 仓库并克隆下来，
> 然后进入项目目录运行 `python -m http.server 8000`，
> 最后打开 http://localhost:8000 预览。

## 四、项目结构

```
.
├── index.html              # 全部功能都在这个文件里
├── serve.ps1               # 本地静态服务（启动演示.bat 会调用）
├── 启动演示.bat             # 双击启动
├── assets/                 # echarts / 字体 / 微信二维码
└── README.md               # 本说明
```

## 五、联系作者

扫码微信交流（策略研究 / 回测方法 / 使用问题）：

![微信二维码](assets/wechat-qr.png)

> 本项目为开源技术演示，不构成荐股；如需投顾类服务请核验对方持牌资质。历史回测不代表未来收益，市场有风险。
