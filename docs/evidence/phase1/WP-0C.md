# WP-0C 证据记录：GitHub 侧交付与验收

- 日期：2026-12-28
- 分支：`agent/WP-0`（远程 `origin/agent/WP-0` 已同步）
- 当前状态：**CI 修复后重跑已变绿（success），待监督方最终验收**——尚未由监督方在验收记录中签认「已完成」

## 1. 仓库、身份与已完成交付

| 项 | 结果 |
|---|---|
| 仓库 | `https://github.com/JasonWu-off/ai-writing-app`（公开） |
| 远程 `main` | `4d702279009220b563f7147aea699553b3ca42fb`（阶段零基线 `4d70227`，保护生效前一次性推送；此后未再直推） |
| 远程 `agent/WP-0` | CI 修复提交 `d42552adb6c306eeeca1d4a742e63b3abc05ae73` 已推送并触发重跑 success；本证据文件的记录提交随后也会推送到同一分支并使 head 前进（触发同一工作流的常规重跑，以 PR #1 最新 checks 为准） |
| PR | #1「WP-0 + WP-1.0: repo skeleton, governance docs, CODEOWNERS, engineering baseline」，state `open`，base `main`，`mergeable_state: blocked`（保护要求批准，符合预期）；共 16 笔提交（修复提交 `d42552a` 时；记录提交后为 17 笔） |
| 凭据身份核验 | 本机凭据存储后续已录入可用 PAT：`git credential fill` 解析到 `jasonwu-dsh`；`GET /user` 返回 `login: jasonwu-dsh`；目标仓库 `permissions.push=true`、`permissions.admin=false`。**全程未打印/记录令牌明文** |
| `.github/CODEOWNERS` | 按 `docs/PROTECTED-PATHS.md` 清单逐项列 `@JasonWu-off`；提交 `5e5af086443f665c32d1ea351e3153c340c56232` `ci(WP-0C): add CODEOWNERS for protected paths`（仅该文件，保护路径单独提交，REVIEW-13） |
| 配置清单 | `docs/GITHUB-SETTINGS.md`（main 保护条目与验收步骤） |
| 本地 main | `4d70227` 未改；本地/远程一致 |

> 过程说明：早先本机尚无 `jasonwu-dsh` PAT（`gh` 未登录，已有 `x-access-token` 条目验证 401），仅完成 CODEOWNERS 与清单等本地准备并登记阻塞；其后需求方在本机凭据存储录入 PAT，推送 `main` 基线、推送 `agent/WP-0` 并开出 PR #1，监督方配置了 main 分支保护并实测「无批准不可合并」通过。

## 2. 首次 CI 失败（PR #1，运行 `52232559364`）

- 触发提交：`d5f4e32`；事件 `pull_request`；运行 ID `52232559364`；开始 `2026-12-28T05:34:05Z`，更新 `2026-12-28T05:34:42Z`；结论 `failure`。
- URL：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52232559364`
- 步骤结果（GitHub API 核实）：Set up job success；Checkout full history success；Set up JDK 17 (Temurin) success；**Set up Android SDK `completed/failure`**；Run verify (full) `completed/skipped`；Upload verify report success。
- 失败原因（监督方日志确认）：`android-actions/setup-android` 默认要安装旧版 `tools` 包，该包已从当前 SDK 仓库下架（cmdline-tools 16.0），`sdkmanager` 报 `Warning: Failed to find package 'tools'`，退出码 1。`bash ./verify` 未执行。
- 结论：属于 CI 的 Android SDK 安装参数问题，不是 verify 或工程基线失败。

## 3. 修复（按监督方《WP-0C CI 修复单》）

- 提交：`d42552adb6c306eeeca1d4a742e63b3abc05ae73` `ci(WP-0C): fix setup-android packages, drop removed legacy tools package`（单独一笔，仅 `.github/workflows/verify.yml`，保护路径；REVIEW-14）。
- 改动：仅给 `Set up Android SDK` 步骤增加：
  ```yaml
  with:
    packages: 'platform-tools platforms;android-35 build-tools;35.0.0'
  ```
  其余内容未动：verify 脚本、其他步骤、四个动作的完整提交 SHA 固定均保持原样。
- 推送：`git push origin agent/WP-0` 成功，`d5f4e32..d42552a  agent/WP-0 -> agent/WP-0`，PR #1 自动更新并重跑 CI。

## 4. CI 重跑结果（最终状态：通过）

- 触发提交：`d42552a`；事件 `pull_request`；运行 ID `52271992250`；job `verify` ID `161651016466`。
- URL：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52271992250`；job：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52271992250/job/161651016466`
- 运行状态：`status=completed`、`conclusion=success`。
  - 工作流运行：创建/启动 `2026-12-28T10:04:04Z`，更新/完成 `2026-12-28T10:08:18Z`（约 4 分 14 秒）。
  - job `verify`：开始 `2026-12-28T10:04:12Z`，完成 `2026-12-28T10:08:17Z`，**245 秒（4 分 05 秒）**。
  - check run `verify`：`status=completed`、`conclusion=success`，同起止时间，ID `161651016466`。
- 步骤逐项：Set up job success；Checkout full history success；Set up JDK 17 (Temurin) success；**Set up Android SDK success**；**Run verify (full) success**；Upload verify report success；Post Set up JDK success；Post Checkout success；Complete job success。
- PR #1 复查：`state=open`、`mergeable_state=blocked`、`head=d42552a`（无批准不可合并符合预期）。

## 5. 监督方已实测项与剩余确认

| 项 | 状态 | 依据 |
|---|---|---|
| main 分支保护已配置 | 监督方已确认 | 监督方消息：分支保护与「无批准不可合并」已实测通过 |
| CODEOWNERS 批准前 PR 不可合并 | 监督方已实测通过 | 同上；API 当前 `mergeable_state=blocked` |
| 直推 main 被拒 | 监督方此前已实测通过 | 交接单要求的三项实测之一；远程 main 保持 `4d70227` 未动 |
| PR #1 上 `verify` CI 实际运行并成功 | **本次已通过** | 运行 `52271992250`，job 245 秒，`conclusion=success` |
| 监督方最终签认 WP-0C 完成 | 待监督方确认 | 本证据提交后由监督方复核；此前 STATUS/TASKS 记「已实施-待监督方验收」 |

## 6. 边界声明

- 本单只改 `.github/workflows/verify.yml` 的 `Set up Android SDK` 步骤 `with.packages` 一处；未改 `verify` 脚本、其他 CI 步骤或 SHA 固定。
- 未向 main 直推任何修复提交；修复只经 `agent/WP-0` 推送并由 PR #1 触发。
- 未打印、未记录、未入仓任何 PAT 明文。
