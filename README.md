# ai-writing-app

一款运行在 Android 手机上的 AI 小说生成 App：本地优先、用户自有模型 API、可配置题材包。当前处于 **阶段一·地基**（监督骨架 → spike → 数据层 → 流水线最小竖切 → 增量再结算探针）。

## 从这里读起

- [AGENTS.md](AGENTS.md) —— 永久规则：权威次序、分支与提交、保护路径、密钥纪律、阶段一硬条款。
- [STATUS.md](STATUS.md) —— 单一进展入口：最后已验证基线 commit、当前工作包、待验收项、下一步。新会话先读它。
- [TASKS.md](TASKS.md) —— 工作包清单：目标、允许路径、范围外、验收命令、冻结判据、状态。
- [docs/REVIEW.md](docs/REVIEW.md) —— 监督方裁定、执行方提问与保护路径申请登记。
- [docs/PROTECTED-PATHS.md](docs/PROTECTED-PATHS.md) —— 保护路径清单与修改流程。
- [docs/ORIGINS.md](docs/ORIGINS.md) —— 参考项目出处登记表（借了什么、没抄什么）。

## 权威依据（按优先级）

1. 阶段一任务书（修订版）与监督方书面裁定（登记于 [docs/REVIEW.md](docs/REVIEW.md)）。
2. [docs/DEVELOPMENT-GUIDE.md](docs/DEVELOPMENT-GUIDE.md)（v3，§17 为最终方向定案）。
3. [docs/DEPENDENCY-FINAL.md](docs/DEPENDENCY-FINAL.md)。
4. [docs/EXECUTION-SAFEGUARDS-FINAL.md](docs/EXECUTION-SAFEGUARDS-FINAL.md)。
5. [docs/RISK-REGISTER.md](docs/RISK-REGISTER.md)。

阶段零文档（`docs/PRD.md`、`docs/FEASIBILITY.md`、`docs/DESIGN-MAPPING.md`、`docs/STAGE-0-REPORT.md`、`research/`）仅作历史记录；阶段一以修订任务书与 v3 指引为准（REVIEW-05）。

## 验收入口

```bash
bash ./verify              # 全量门禁；退出码即结论
bash ./verify --fast       # pre-commit 快速子集，只作反馈
bash ./verify --stage <name>
bash ./verify --report <path>
```

## 阶段纪律

- 只在 `agent/<工作包ID>` 分支提交；`main` 只由监督方经 PR 批准合并。
- 密钥、真实 API 配置、用户正文与真实数据永不入仓；测试只用虚构样本。
- 保护路径改动先申请、单独提交；详见 [docs/PROTECTED-PATHS.md](docs/PROTECTED-PATHS.md)。
- 一切「完成」以监督方在干净 worktree 重跑 verify＋真机装跑为准；自报不算数。
