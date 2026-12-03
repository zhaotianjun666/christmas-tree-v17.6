# 雪夜 · 星火圣诞树 v17.6

单文件网页：极光雪夜背景 + 发光粒子堆叠成的圣诞树，纯前端 Canvas/WebGL 实现，双击即可打开。

## 目录说明

```
christmas-tree-v17.6/
├── index.html   页面本体（GitHub Pages 默认入口）
├── .nojekyll    告诉 GitHub Pages 不要用 Jekyll 处理，避免文件被过滤
└── README.md
```

## 部署到 GitHub Pages（网页操作，2 分钟）

1. 登录 GitHub，点右上角 **+ → New repository**，仓库名填 `christmas-tree-v17.6`，选 **Public**，不要勾选初始化 README。
2. 进入新仓库，点 **uploading an existing file**，把本目录里的 `index.html` 和 `.nojekyll` 一起拖进去，Commit。
3. 仓库 **Settings → Pages**，Source 选 **Deploy from a branch**，Branch 选 `main` / 根目录 `/ (root)`，Save。
4. 等 1 分钟左右，访问 `https://<你的用户名>.github.io/christmas-tree-v17.6/`。

## 部署到 GitHub Pages（命令行，一条命令）

```bash
GH_USER=你的用户名 GH_TOKEN=你的PAT ./deploy.sh
```

PAT 在 GitHub **Settings → Developer settings → Personal access tokens → Tokens (classic)** 生成，勾选 `repo` 权限即可。
脚本会：创建公开仓库 → 推送代码 → 开启 GitHub Pages → 轮询直到站点可访问，最后打印访问地址。

## 备注

- 页面字体走 `miaoda.feishu.cn` 字体镜像，断网时自动回落到系统字体，不影响使用。
- GitHub Pages 是海外节点，国内访问可能偏慢；如需国内快速访问，可改发到 Gitee Pages 或对象存储静态托管。
