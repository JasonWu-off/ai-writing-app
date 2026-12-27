# STATUS

> 单一进展入口。任何新 session 读本文件即可接续，不依赖对话记忆。

## 当前阶段

- **阶段 0：已完成，等待用户验收。** 不写产品代码；验收通过前不进入阶段 1。
- 阶段 0 交付物：`docs/PRD.md`、`docs/FEASIBILITY.md`、`docs/DESIGN-MAPPING.md`、`docs/STAGE-0-REPORT.md`，均已落库并提交。
- 最近更新：2026-12-27。

## 权威与纪律

- 视觉数值唯一权威：任务书给出的 Atlas 参数。图库模板「和行」只在 DESIGN-MAPPING 中作版式结构参考，不进入 PRD 调研路径，不用其配色覆盖 Atlas。
- 密钥纪律：不在对话中索要密钥，不写进代码/仓库/日志；阶段 0 未注册账号、未产生付费调用。
- 提交规范：Conventional Commits，一事一提交。报告内不写自身 commit hash，统一记在本文件。

## 交付物

| # | 文件 | 状态 | 对应提交 |
|---|---|---|---|
| 0 | 仓库基线：`README.md`、`.gitignore`、`STATUS.md` | 完成 | `fb55c5d` chore: bootstrap stage-0 repository baseline |
| — | `research/template-hexing-notes.md`、`research/sources.md` | 完成 | `1b7f206` docs: record hexing template layout notes and source list |
| 1 | `docs/FEASIBILITY.md` | 完成 | `1ca1abe` docs: add feasibility research for stage 0 |
| 2 | `docs/PRD.md` | 完成 | `11eccaf` docs: add stage-0 PRD |
| 3 | `docs/DESIGN-MAPPING.md` | 完成 | `a59980c` docs: add atlas-to-compose design mapping |
| 4 | `docs/STAGE-0-REPORT.md` | 完成 | 见下方「提交记录」 |

## 提交记录

| 序 | hash | 类型 | 说明 |
|---|---|---|---|
| 1 | `fb55c5d` | chore | bootstrap stage-0 repository baseline |
| 2 | `1b7f206` | docs | record hexing template layout notes and source list |
| 3 | `1ca1abe` | docs | add feasibility research for stage 0 |
| 4 | `11eccaf` | docs | add stage-0 PRD |
| 5 | `a59980c` | docs | add atlas-to-compose design mapping |
| 6 | 见 `git log` 中 `docs: add stage-0 report and finalize status` | docs | add stage-0 report and finalize status |
| 7 | 见 `git log` 中 `docs: record stage-0 commit hashes in STATUS` | docs | 把第 6 笔的 hash 回填到本文件（本文件无法记录自身提交的 hash，第 7 笔的 hash 以 `git log` 为准） |

> 查看方式：`git -C D:\DSHWork\ai-writing-app log --oneline`。

## 已核实事实（摘要，详见 docs/FEASIBILITY.md）

- DeepSeek 官方 API（核实 2026-12-27）：模型 `deepseek-flash`（DeepSeek-V4.1-Flash-1214）与 `deepseek-v4-pro`；上下文 1M、输出上限 384K；`stream: true` 走 SSE，`data: [DONE]` 结束；等待期 `: keep-alive`；10 分钟未开始推理关连接；按账号并发 2500 / 500；思考模式默认开启，写作动作建议关闭。
- 价格（元/百万 tokens，空闲/高峰）：`deepseek-flash` 命中 0.02/0.04、未命中 1/2、输出 4/8；`deepseek-v4-pro` 0.15/0.30、4.5/9.0、13.5/27.0；高峰为北京时间周一至周五（不含法定节假日）9:00–12:00、14:00–18:00。
- 火山方舟：Chat Completions API 页面存在、兼容 OpenAI SDK、有模型价格页（Doubao-Seed-2.2-turbo 输入 3.00 / 缓存命中 0.15 / 输出 15.00 元每百万 tokens，输入长度档 [0,1024]）；流式细节/上下文/限流未取到正文 → 未核实。
- Ktor Client SSE 插件：只需 `ktor-client-core`，可配自动重连、事件过滤、诊断 bufferPolicy（官方文档已读）。
- Compose Rich Editor：Apache-2.0，1.3.0，基于 state-based `BasicTextField`，支持 Markdown/HTML 导入导出、撤销重做；Sora Editor：LGPL-2.1，代码编辑器，基于自定义 View。
- Android `RenderEffect` 类存在（模糊 API，Android 12 引入）；实时模糊在 Android 12 及以下会闪退为任务书给定实测结论，按此降级。

## 未核实项（汇总，明细见各文档）

- FEASIBILITY §6：火山方舟流式/上下文/限流/实名要求/完整价格；OpenAI 定价与上下文；自建网关文档；DeepSeek 取消后服务端计费语义；Compose `BasicTextField`/`TextFieldState` 5 万字级滚动/输入/选区/流式追加/撤销栈实测；Compose Rich Editor 长文性能与版本兼容；Apache POI 等 Android 生成 docx 可行性；Room FTS 中文分词；上架合规清单；OkHttp SSE 官方页面本次未重读。
- DESIGN-MAPPING §11：22 项设计数值缺口（浅色缺失 token、onPrimary、M3 其余槽位、玻璃层底色/透明度、字重/字体、M3 组件圆角、squircle 曲线、Dock 内部尺寸、卡片/行高/内边距、状态栏/标题栏、键盘弹出时 Dock 行为、弹簧 stiffness、卡片缩放档、转场缓动、菜单/弹窗玻璃档位、降级实色面、Dock 选中变色、图标库、空/加载/错误态样式）。
- account-atlas 上游仓库参数未打开，Atlas 数值全部以任务书摘要为准。

## 待用户拍板

全部见 `docs/STAGE-0-REPORT.md` §4（D-01～D-22）与 `docs/DESIGN-MAPPING.md` §10（C-01～C-14）/ §11（D-* 未核实项）。最关键的五项：

1. D-01 首发定位：自用工具（推荐）还是准备上架。
2. D-02 首发主场景：网文小说（推荐）还是自媒体文案。
3. D-03 MVP 纯文本 / Markdown 源文（推荐），富文本放后续。
4. D-07 阶段 1 先接 DeepSeek 官方 API（推荐）。
5. D-13 三级文字 30% 对比度约 2.4:1：仅用于非关键信息（推荐）还是提亮。

## 下一步

1. 等用户验收阶段 0；按 `docs/STAGE-0-REPORT.md` §4 收集拍板结果并回填本文件。
2. 验收通过后另起阶段 1（MVP）任务：第一件事是 5 万字编辑器性能 spike，然后按 `STAGE-0-REPORT.md` §2 顺序实现。
3. 阶段 0 期间不写产品代码、不注册账号、不产生付费调用。
