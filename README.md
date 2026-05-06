# 📖 Webnovel Writer for Codex

基于 [lingfengQAQ/webnovel-writer](https://github.com/lingfengQAQ/webnovel-writer) v6.0.0 适配 **Codex Desktop App** 的长篇网文 AI 创作系统。

**专为编程小白设计，全程中文对话即可创作 200 万字级长篇小说。**

---

## ✨ 功能特色

- 🤖 **AI 辅助创作**：规划大纲 → 写作 → 审查 → 提交全流程
- 📊 **追读力分析**：量化评估章节吸引力
- 🧠 **记忆系统**：防止 AI "遗忘"和"幻觉"
- 📁 **结构化管理**：自动维护角色、世界观、剧情线
- 🎨 **14 种题材模板**：玄幻/都市/科幻/仙侠/历史/言情/悬疑等
- 📈 **可视化面板**：项目状态、实体图谱一目了然
- 🔍 **RAG 检索**：智能上下文检索，提升连贯性
- 💬 **自然语言交互**：像聊天一样写小说

---

## 🚀 快速开始（3 步）

### 第 1 步：安装

打开终端（Terminal.app），执行：

```bash
cd ~/Documents
# 解压下载的文件（如果是 zip）
unzip webnovel-writer-codex.zip
# 或解压 tar.gz
# tar xzf webnovel-writer-codex.tar.gz

cd webnovel-writer-codex
chmod +x setup.sh
./setup.sh
```

### 第 2 步：在 Codex App 中打开

1. 打开 **Codex Desktop App**
2. 点击 **File** → **Open Folder**
3. 选择 `webnovel-writer-codex` 文件夹
4. Codex 会自动读取 `AGENTS.md`

### 第 3 步：开始创作

在对话框中直接用中文聊天：

```
你：我想写一本玄幻小说，帮我初始化一下
Codex：好的！请告诉我书名和作者名...
你：书名叫《万古剑神》，作者是张三
Codex：✅ 项目初始化完成！
你：帮我规划第 1 章大纲
你：写第 1 章
你：审查一下
```

**全程不需要敲命令！**

---

## 📚 完整功能列表

| 功能 | 你说的话 | 说明 |
|------|---------|------|
| 初始化 | 「初始化一本小说」 | 创建项目结构 |
| 规划 | 「规划第 X 章」 | 设计章节大纲 |
| 写作 | 「写第 X 章」 | 创作章节内容 |
| 审查 | 「审查前 5 章」 | 多维度质量检查 |
| 查询 | 「查一下主角信息」 | 查询角色/设定/剧情 |
| 记忆 | 「记住这个设定」 | 更新记忆系统 |
| 状态 | 「项目进度」 | 查看当前状态 |
| 备份 | 「备份」 | 保存进度 |
| 面板 | 「打开面板」 | 启动可视化 Dashboard |

---

## 🎨 支持的题材

玄幻 · 都市 · 科幻 · 仙侠 · 历史 · 言情 · 悬疑 · 奇幻 · 末日 · 游戏 · 知乎短篇 · 狗血言情 · 规则悬疑 · 现实主义 · 年代剧

---

## 📁 项目结构

```
webnovel-writer-codex/
├── AGENTS.md              ← 🔴 Codex 创作指令（核心）
├── setup.sh               ← 安装脚本
├── README.md              ← 本文件
├── requirements.txt       ← Python 依赖
├── .env.example           ← RAG 配置模板
├── LICENSE                ← GPL v3 许可证
│
├── scripts/               ← 🔴 核心引擎（28 个 Python 模块）
│   ├── webnovel.py        ← 统一入口
│   ├── init_project.py    ← 初始化
│   ├── story_system.py    ← Story System
│   ├── review_pipeline.py ← 审查流水线
│   ├── chapter_commit.py  ← 章节提交
│   ├── data_modules/      ← 数据模块（51 个文件）
│   └── ...
│
├── agents/                ← Agent 定义（4 个）
│   ├── context-agent.md   ← 上下文检索
│   ├── data-agent.md      ← 数据持久化
│   ├── reviewer.md        ← 审查智能体
│   └── deconstruction-agent.md ← 参考拆解
│
├── skills/                ← 技能定义（7 个）
│   ├── webnovel-init/     ← 初始化技能
│   ├── webnovel-plan/     ← 规划技能
│   ├── webnovel-write/    ← 写作技能
│   ├── webnovel-review/   ← 审查技能
│   ├── webnovel-query/    ← 查询技能
│   ├── webnovel-learn/    ← 学习技能
│   └── webnovel-dashboard/← 面板技能
│
├── dashboard/             ← 可视化面板（Flask Web 应用）
├── genres/                ← 题材模板（14 种）
├── references/            ← 参考数据
├── templates/             ← 输出模板
├── docs/                  ← 架构文档与设计文档
│
└── .webnovel/             ← 📁 运行时数据（自动生成）
    ├── state.json
    ├── index.db
    └── tmp/
```

---

## 🔧 进阶配置

### RAG 配置（可选）

编辑 `.env` 文件，填写 API Key：

```bash
# 向量嵌入（推荐 ModelScope，免费额度）
EMBED_BASE_URL=https://api-inference.modelscope.cn/v1
EMBED_MODEL=Qwen/Qwen3-Embedding-8B
EMBED_API_KEY=你的key

# 重排序（推荐 Jina AI）
RERANK_BASE_URL=https://api.jina.ai/v1
RERANK_MODEL=jina-reranker-v3
RERANK_API_KEY=你的key
```

### CC-Switch 模型切换

1. 安装：`brew install --cask cc-switch`
2. 打开 CC-Switch，添加 DeepSeek 提供商
3. 填写 API Key 和模型名
4. 启用后重启 Codex App

### 可视化面板

```bash
python3 -X utf8 -m dashboard
```

启动后在浏览器中查看项目状态、实体图谱、章节内容。

---

## ❓ 常见问题

**Q: Codex 打开后不认 AGENTS.md？**
A: 确保文件名是 `AGENTS.md`（全大写），且在项目根目录。

**Q: Python 脚本报错？**
A: 运行 `python3 --version` 确认 Python >= 3.8。运行 `./setup.sh` 安装依赖。

**Q: 怎么切换模型？**
A: 用 CC-Switch 工具一键切换。

**Q: 数据丢失了怎么办？**
A: 项目数据在 `.webnovel/` 目录，备份由系统自动管理。

**Q: 能写多长的小说？**
A: 理论上无限制，RAG 系统支持 200 万字量级。

---

## 📄 许可证

GPL v3 — 详见 [LICENSE](LICENSE)

## 🙏 致谢

- [lingfengQAQ](https://github.com/lingfengQAQ) — 原始项目作者
- [OpenAI Codex](https://openai.com/codex/) — 运行平台
- [CC-Switch](https://github.com/farion1231/cc-switch) — 模型切换工具
