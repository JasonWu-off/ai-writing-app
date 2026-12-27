# ai-writing-app

一款运行在 Android 手机上的 AI 写作 App：人主笔、AI 辅助（续写 / 扩写 / 润色 / 改写 / 缩写 / 起名 / 大纲），流式生成、可中断、可回退版本、本地保存与导出。

当前处于 **阶段 0（产品定义 + 可行性调研 + 设计落地预研）**，尚未写任何产品代码。

## 从这里读起

- [STATUS.md](STATUS.md) —— 单一进展入口：当前阶段、交付物、commit、待拍板决策、下一步。新 session 先读它。
- [docs/PRD.md](docs/PRD.md) —— 产品定义（目标用户、场景优先级、功能清单、不做清单）。
- [docs/FEASIBILITY.md](docs/FEASIBILITY.md) —— 可行性调研（技术路线、AI 接口、编辑器、存储、风险）。
- [docs/DESIGN-MAPPING.md](docs/DESIGN-MAPPING.md) —— Atlas → Compose Material 3 映射与冲突清单。
- [docs/STAGE-0-REPORT.md](docs/STAGE-0-REPORT.md) —— 阶段报告与待拍板决策清单。
- [research/](research/) —— 调研原始摘录（模板版式观察、来源清单）。

## 阶段纪律

- 阶段 0 只做调研与文档，不写产品代码；经用户验收后才进入阶段 1。
- 视觉数值唯一权威是任务书给出的 Atlas 参数；图库模板只作版式结构参考，不进入配色。
- 密钥由用户在 App 设置页自行填入、本地保存；不入库、不进日志、不在对话中索要。
- 所有结论附证据（官方链接、实测数据、文件路径）；查不到的写「未核实」。
