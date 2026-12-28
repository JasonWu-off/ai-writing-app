# STATUS

> 单一进展入口。任何新 session 读本文件＋`TASKS.md`＋`docs/REVIEW.md` 即可接续，不依赖对话记忆。STATUS 与 git 不一致时以 git 为准。
> 只记事实：最后已验证基线 commit、已实施待验收项、阻塞、下一步。自报「完成」不等于验收通过。

## 当前阶段

- **阶段一·地基，进行中**：监督与验收骨架 → 工程基线与四个 spike → 数据层 → 流水线最小竖切 → 增量再结算 A/B 探针（WP-4 为 WP-3 里程碑后的独立闸门）。
- 阶段零文档仅作历史记录；阶段一权威依据为修订任务书、监督方裁定（`docs/REVIEW.md`）与 `docs/DEVELOPMENT-GUIDE.md` v3。
- 最近更新：2026-12-28。

## 基线与分支

| 项 | 值 |
|---|---|
| 远程仓库 | `origin` = `https://github.com/JasonWu-off/ai-writing-app.git`（公开）；`main`=`4d70227`（阶段零基线，未合并 WP-0 提交）；`agent/WP-0` 已推送 CI 修复提交 `d42552a`（记录提交随后推送到同一分支，head 前进；以 `git ls-remote` 为准） |
| 执行方身份 | 机器账号 `jasonwu-dsh`（Write，push=true、admin=false）；本机 PAT 已通过 `git credential fill` 解析并核验身份，全程未打印明文；提交身份 `DSHWork Agent <agent@dshwork.local>` |
| PR | #1「WP-0 + WP-1.0: repo skeleton, governance docs, CODEOWNERS, engineering baseline」open，base `main`，`mergeable_state=blocked`（保护要求批准，符合预期）；修复提交 `d42552a` 的 CI 已 success，记录提交推送后以最新 checks 为准 |
| 监督方已验收基线 | WP-0A／WP-0B：`cd15e04` 复核通过（2026-12-28）；REVIEW-12 整改 `95cb0e3` 记录于 `a407830`；WP-1.0 与 WP-0C 待监督方最终验收 |
| 最近提交 | `d42552a` `ci(WP-0C): fix setup-android packages, drop removed legacy tools package`；随后本记录提交 `chore(WP-0C): record CI rerun evidence and fix status` |

## 工作包状态（事实口径）

| 包 | 状态 | 说明 |
|---|---|---|
| WP-0A | 已验收（监督方 2026-12-28） | 四份权威文档、三件套、保护路径清单、REVIEW、ORIGINS 等；REVIEW-11 已追认 |
| WP-0B | 已验收（监督方 2026-12-28）；加严整改已落实 | `verify` 骨架＋gitleaks＋许可证策略＋CI/pre-commit；REVIEW-12 整改 `95cb0e3` 工作流四个动作固定完整提交 SHA，干净重跑 verify 退出 0 |
| WP-0C | 已实施-待监督方验收（CI 已绿） | `CODEOWNERS` `5e5af08`；PR #1 已开；首次 CI `52232559364` 在 `Set up Android SDK` 失败（默认 `tools` 包已下架）→ 按监督方修复单提交 `d42552a`（仅加 `with.packages`）并推送 → 重跑 `52271992250` `conclusion=success`，job 245 秒，`Run verify (full)` success。监督方已实测分支保护与无批准不可合并。最终以监督方签认为准 |
| WP-1.0 | 已实施-待监督方验收 | `40ea179`：Gradle 8.11.1 wrapper、AGP 8.7.3、Kotlin 2.0.21、Licensee 1.14.1、`:app` 最小壳＋单测；`40ea179` 与最终 HEAD 干净工作区全量 verify 退出 0 |
| S-1～S-4 | 未开始 | 已放行本地开工；时间盒与判据冻结 |
| WP-2、WP-3、WP-4 | 未开始 | WP-2 及以后须等 WP-0C 监督方签认完成（含服务器保护实测）后开工 |

## 已验证事实

- 监督方复核 WP-0A／WP-0B：全新 detached worktree 跑 `bash ./verify` 退出 0、`dirty:false`；四份权威文档哈希一致；保护路径清单与提交链符合；REVIEW-11 追认；REVIEW-12 动作 SHA 固定整改完成。
- WP-1.0 本地验证（`40ea179`，干净工作区）：`bash ./verify` 退出 0；env PASS（JDK 17.0.21.1、SDK android-34/35/36、Gradle 8.11.1、AGP 8.7.3、Kotlin 2.0.21）；build PASS（`app-debug.apk` 9,435,678 字节）；unit PASS（`AppInfoTest` 1 用例 0 失败）；lint PASS（0 errors, 3 warnings：OldTargetApi/DataExtractionRules/MissingApplicationIcon）；license PASS；gitleaks PASS（v8.30.1 全历史）；tokens/screenshot/arch/connected 如实 SKIP。首次因 compileSdk 34 与 core-ktx 1.15.0 要求 ≥35 失败，已安装 `platforms;android-35` 并改 compileSdk 35 后通过。
- WP-0C CI 事实（GitHub API 核实）：
  - 首次运行 `52232559364`（head `d5f4e32`，event `pull_request`）：`conclusion=failure`；步骤 4 `Set up Android SDK` failure，步骤 5 `Run verify (full)` skipped；原因：`sdkmanager` 报 `Warning: Failed to find package 'tools'`（旧 tools 包已从 SDK 仓库下架，cmdline-tools 16.0）。
  - 修复 `d42552a`：仅 `Set up Android SDK` 步骤加 `with: packages: 'platform-tools platforms;android-35 build-tools;35.0.0'`；其余未动（REVIEW-14）。
  - 重跑 `52271992250`（head `d42552a`）：`status=completed`、`conclusion=success`；run 10:04:04Z–10:08:18Z（约 4 分 14 秒）；job `verify` 10:04:12Z–10:08:17Z = **245 秒（4 分 05 秒）**；步骤 4、5 均 success；check run `verify` conclusion=success，ID `161651016466`。
- 远程 `main` 保持 `4d70227`；修复只推 `agent/WP-0`；PR #1 当前 `state=open`、`mergeable_state=blocked`。
- 工具链详见 `docs/TOOLCHAIN.md`；安装位置：Temurin JDK `17.0.21.1+2` 在 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（仓库外）；gitleaks 在 `.tools/`；Android SDK 在 `C:\Users\shouj\AppData\Local\Android\Sdk`。

## 未决／阻塞

- **无阻塞**：`jasonwu-dsh` PAT 已在本机可用且验证通过；WP-0C CI 已绿。
- **待监督方最终验收**：WP-0C（`d42552a`，CI 重跑 success）；WP-1.0（`40ea179`）；REVIEW-12 整改复核。监督方签认前不把 WP-0C 写成「已验收」。
- **WP-1 真实接口实测**：S-3 需需求方在本机未入仓配置中填 baseURL/key/model（REVIEW-10），等待期间只做 fixture，不记通过。
- WP-2 及以后仍须等 WP-0C 监督方签认完成后开工；S-1～S-4 可在本地继续。

## 下一步

1. 通知监督方：修复提交 `d42552a`，PR #1 的 `verify` 最终状态 **success**，job 245 秒，运行链接 `https://github.com/JasonWu-off/ai-writing-app/actions/runs/52271992250`；请监督方最终签认 WP-0C，并在 PR #1 上批准/合并（执行方不直推 main、不自行合并）。
2. 按 TASKS.md 顺序开始 S-1（datastore-tink 兼容 spike，0.5 天）；S-2／S-4 可并行准备；S-3 待需求方提供本机未入仓 API 配置后做真实接口实测。
3. WP-2 及以后保持不开工，直到 WP-0C 被监督方记为已验收。
