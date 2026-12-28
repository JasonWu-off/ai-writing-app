# STATUS

> 单一进展入口。任何新 session 读本文件＋`TASKS.md`＋`docs/REVIEW.md` 即可接续，不依赖对话记忆。STATUS 与 git 不一致时以 git 为准。
> 只记事实：最后已验证基线 commit、已实施待验收项、阻塞、下一步。自报「完成」不等于验收通过。

## 当前阶段

- **阶段一·地基，进行中**：监督与验收骨架 → 工程基线与四个 spike → 数据层 → 流水线最小竖切 → 增量再结算 A/B 探针（WP-4 为 WP-3 里程碑后的独立闸门）。
- 阶段零文档仅作历史记录；阶段一权威依据为修订任务书、监督方裁定（`docs/REVIEW.md`）与 `docs/DEVELOPMENT-GUIDE.md` v3。
- 最近更新：2026-12-28（晚）。
- 自动化政策已落仓（`docs/AUTOMATION.md`，PR 编号待回填）；协作方式切换为 Issue 驱动（详见 `AGENTS.md`「协作方式（自动化，2026-12-28 起）」）。

## 基线与分支

| 项 | 值 |
|---|---|
| 远程仓库 | `origin` = `https://github.com/JasonWu-off/ai-writing-app.git`（公开） |
| `main`（最新已验证基线） | `4a4dbdd3c2df242e57e003bd425f38ee1273e869` `Merge pull request #1 from JasonWu-off/agent/WP-0`；监督方签认时共 25 个提交 |
| PR #1 | 已由监督方以仓库所有者身份批准并合并；合并提交 `4a4dbdd` |
| 当前收尾分支 | `agent/WP-0C-closeout`（从 `origin/main` `4a4dbdd` 拉出；仅改 `docs/evidence/phase1/WP-0C.md`、`STATUS.md`、`TASKS.md`、`docs/REVIEW.md` 记录，不改代码/脚本/CI） |
| 执行方身份 | 机器账号 `jasonwu-dsh`（Write；`push=true`、`admin=false`）；提交身份 `DSHWork Agent <agent@dshwork.local>` |
| 凭据定案 | 经典 PAT，权限 `repo` ＋ `workflow`；由需求方在本机凭据存储录入，未打印/未入仓明文。**到期日 2027-03-28**，到期前由需求方续期。经验：涉及 `.github/workflows` 的推送前先确认 PAT 具备 `workflow` 权限（首次漏选导致推送被拒、CI 文件推不上） |

## 工作包状态（事实口径）

| 包 | 状态 | 说明 |
|---|---|---|
| WP-0A | 已验收（监督方 2026-12-28） | 四份权威文档原样入仓、三件套、保护路径清单、REVIEW、ORIGINS；REVIEW-11 追认 |
| WP-0B | 已验收（监督方 2026-12-28） | `verify` 骨架＋gitleaks＋许可证策略＋CI/pre-commit；REVIEW-12 整改 `95cb0e3` 工作流四个动作固定完整提交 SHA；干净重跑 verify 退出 0 |
| WP-0C | **已验收／完成（监督方 2026-12-28 晚签认）** | 三项实测全部通过：①直推 main 被拒 `GH006: Protected branch update failed for refs/heads/main — At least 1 approving review is required`；②CI 在 PR 上实际运行并通过（修复 `d42552a` 后 `52271992250` success，记录提交 `91fcfe2` 的 `52273143126` success）；③批准前不可合并（Merging is blocked）。PR #1 已批准合并：`4a4dbdd`，main 25 提交。详见 `docs/evidence/phase1/WP-0C.md`。收尾记录经 `agent/WP-0C-closeout` PR 合入后彻底关闭 |
| WP-1.0 | 已实施，随 PR #1 合并入 main | `40ea179`：Gradle 8.11.1 wrapper、AGP 8.7.3、Kotlin 2.0.21、Licensee 1.14.1、`:app` 最小壳＋单测；干净工作区全量 verify 退出 0（build/unit/lint/license/gitleaks PASS，其余如实 SKIP）；监督方书面验收结论未单独列出，待确认 |
| S-1～S-4 | 未开始 | 时间盒与判据冻结；S-1 设备级场景须在 WP-1 关闭前补完实测；S-3 真实接口待需求方在本机未入仓配置中填 baseURL/key/model（REVIEW-10），之前只做 fixture、不记通过 |
| WP-2 | 已解冻（按监督方收尾单） | 收尾 PR 合并、WP-0C 彻底关闭后，按 TASKS.md 顺序开工；本分支不做 WP-2 代码 |
| WP-3、WP-4 | 未开始 | 按顺序在 WP-2 后推进；WP-4 固定 2 天独立闸门 |

## WP-0C 最终验收证据摘要

- **直推 main 被拒**：监督方电脑端实测 `git push origin HEAD:main`，服务器拒绝，原话 `GH006: Protected branch update failed for refs/heads/main — At least 1 approving review is required`；远程 main 未变动。
- **CI 实际运行且通过**：首次 `52232559364`（提交 `d5f4e32`）在 `Set up Android SDK` 失败——默认旧 `tools` 包已下架，`sdkmanager` 报 `Warning: Failed to find package 'tools'`，`Run verify (full)` 被跳过；按监督方修复单提交 `d42552a`（仅 setup-android 增 `packages` 两行，REVIEW-14）→ 重跑 `52271992250` success，job 245 秒；记录提交 `91fcfe2` → 重跑 `52273143126` success，job 160 秒；两轮步骤 4 与步骤 5 均 success。
- **无批准不可合并**：PR #1 批准前显示 `Merging is blocked`、合并按钮禁用（监督方浏览器核实）；保护规则：PR 必需、批准数 1、陈旧批准作废、Code Owners 审查、状态检查 `verify` 必需、分支须最新、管理员不可绕过、强推与删分支关闭。
- **合并**：PR #1 由监督方以仓库所有者身份批准并合并，合并提交 `4a4dbdd`；`main` 共 25 个提交。治理链路（agent 分支 → PR → CI → 所有者批准 → 合并）端到端跑通。
- **凭据经验**：经典 PAT 权限 `repo`＋`workflow`；首次漏选 `workflow` 导致分支推送被拒、CI 文件推不上；今后涉及 `.github/workflows` 的推送先确认 `workflow` 权限。到期日 2027-03-28，到期前需求方续期。

## 未决／阻塞

- 无阻塞。收尾 PR（`agent/WP-0C-closeout` → `main`）待 CI 绿后由监督方批准合并；执行方不直推 main、不自行合并。
- 收尾 PR 合并后 WP-0C 彻底关闭，WP-2 解冻开工。
- S-3 真实接口实测依赖需求方本机未入仓配置；其余 S-1／S-2／S-4 可本地推进。
- WP-1.0 监督方书面验收结论未单独列出（代码已在 main `4a4dbdd`），待监督方确认；不自行改记为已验收。

## 下一步

1. 推送 `agent/WP-0C-closeout`，开 PR（base `main`），等 `verify` CI 绿后通知监督方批准合并；不直推 main。
2. 收尾 PR 合并后按 TASKS.md 开工 WP-2（顺序锁死：Room 基座 → 全数据域 → 不变量/迁移 → 备份），并按可用时间推进 S-1～S-4（S-3 等需求方配置）。
3. 凭据到期日 2027-03-28 前由需求方续期；如遇权限不足立即停推送并在本文件记阻塞。
