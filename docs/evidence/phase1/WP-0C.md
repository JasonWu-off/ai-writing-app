# WP-0C 证据记录：GitHub 侧交付与验收（最终）

- 日期：2026-12-28
- 状态：**已验收／完成**（监督方 2026-12-28 晚正式签认 WP-0C 完成）
- 收尾分支：`agent/WP-0C-closeout`（从合并后的 `origin/main` `4a4dbdd` 拉出，仅更新记录文件，不改代码/脚本/CI 配置）

## 1. 最终事实

| 项 | 结果 |
|---|---|
| 仓库 | `https://github.com/JasonWu-off/ai-writing-app`（公开） |
| `main` | 合并提交 `4a4dbdd3c2df242e57e003bd425f38ee1273e869`（`Merge pull request #1 from JasonWu-off/agent/WP-0`）；监督方签认时 main 共 **25** 个提交 |
| PR #1 | 「WP-0 + WP-1.0: repo skeleton, governance docs, CODEOWNERS, engineering baseline」；监督方以仓库所有者身份批准并合并；合并提交 `4a4dbdd` |
| 合并前 head | `91fcfe25adfacedb406da1b432670e785df74134`（`chore(WP-0C): record CI rerun evidence and fix status`） |
| `.github/CODEOWNERS` | 按 `docs/PROTECTED-PATHS.md` 清单逐项列 `@JasonWu-off`；提交 `5e5af086443f665c32d1ea351e3153c340c56232`（保护路径单独提交，REVIEW-13） |
| 配置清单 | `docs/GITHUB-SETTINGS.md` |
| 执行方机器账号 | `jasonwu-dsh`（Write；API 核验 `permissions.push=true`、`admin=false`）；提交身份 `DSHWork Agent <agent@dshwork.local>` |
| 签认日期 | 2026-12-28（晚） |

## 2. 监督方三项验收实测结论（全部通过）

| # | 验收项 | 监督方实测结论 | 关键标识 |
|---|---|---|---|
| 1 | 直推 `main` 被服务器拒绝 | 监督方在电脑端实测 `git push origin HEAD:main`，服务器拒绝，远程 `main` 未变动 | `GH006: Protected branch update failed for refs/heads/main — At least 1 approving review is required` |
| 2 | CI 在 PR 上实际运行且通过 | 首次运行因 setup-android 默认 `tools` 包下架失败（已如实记录，见 §5）；修复提交 `d42552a` 经监督方逐行核对 diff 仅新增 `packages` 两行且 REVIEW-14 登记无误，重跑 success；记录提交 `91fcfe2` 再次运行 success | run `52273143126`（`conclusion=success`）；修复重跑 `52271992250`（success）；首次失败 `52232559364` |
| 3 | 无批准不可合并 | PR #1 在批准前页面显示 `Merging is blocked`、合并按钮禁用（监督方经浏览器核实）；分支保护规则逐项核对无误 | 分支保护条目：PR 必需、批准数 1、陈旧批准作废、Code Owners 审查、状态检查 `verify` 必需、分支须最新、管理员不可绕过、强推与删分支关闭 |

监督方结论：受治理的完整链路（agent 分支 → PR → CI → 所有者批准 → 合并）已端到端跑通。随后监督方以仓库所有者身份批准并合并 PR #1，合并提交 `4a4dbdd`。

## 3. 凭据定案与经验（重要）

- 最终可用凭据：经典 PAT，权限 **`repo` ＋ `workflow`**（由需求方在本机凭据存储录入机器账号 `jasonwu-dsh`；全程未打印、未记录、未入仓明文）。
- 故障经验：创建 PAT 时一度漏选 `workflow` 权限，导致首次分支推送被拒、`.github/workflows/**` 相关文件推不上。**今后凡涉及 `.github/workflows` 的推送，先确认 PAT 具备 `workflow` 权限。**
- 到期日：**2027-03-28**；到期前由需求方续期。到期或权限不足时执行方立即停止相关推送并在 STATUS 记阻塞，不自行更换凭据。
- 早先曾出现 `gh` 未登录、本机仅有失效 `x-access-token` 条目（对 API 返回 401）的阻塞阶段；需求方录入可用 PAT 后解除，记录见 §4 历史。

## 4. 过程记录（从本地准备到合并）

1. 本机无 `jasonwu-dsh` 可用 PAT 阶段：仅完成 CODEOWNERS（`5e5af08`，REVIEW-13）、`docs/GITHUB-SETTINGS.md`、证据与 STATUS/TASKS 的本地准备；未推送、未改远程。
2. 需求方在本机凭据存储录入可用凭据后：`git credential fill` 解析到 `jasonwu-dsh`，`GET /user` 返回 `login: jasonwu-dsh`，目标仓库 `permissions.push=true`、`admin=false`；未打印明文。随后添加 `origin`，按交接单推送 `main` 基线（`4d70227`，仅保护生效前一次）与 `agent/WP-0`，开出 PR #1。
3. 监督方配置 main 分支保护并实测通过「直推 main 被拒」「无批准不可合并」；PR #1 首次 CI 失败（见 §5），修复后重跑通过（见 §6），最终批准并合并（`4a4dbdd`）。

## 5. 首次 CI 失败（PR #1，运行 `52232559364`）

- 触发提交：`d5f4e32`；事件 `pull_request`；运行 ID `52232559364`；开始 `2026-12-28T05:34:05Z`，更新 `2026-12-28T05:34:42Z`；结论 `failure`。
- URL：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52232559364`
- 步骤结果（GitHub API 核实）：Set up job success；Checkout full history success；Set up JDK 17 (Temurin) success；**Set up Android SDK `completed/failure`**；Run verify (full) `completed/skipped`；Upload verify report success。
- 失败原因（监督方日志确认）：`android-actions/setup-android` 默认要安装旧版 `tools` 包，该包已从当前 SDK 仓库下架（cmdline-tools 16.0），`sdkmanager` 报 `Warning: Failed to find package 'tools'`，退出码 1。`bash ./verify` 未执行。
- 结论：CI 的 Android SDK 安装参数问题，不是 verify 或工程基线失败。

## 6. CI 修复与重跑结果

- 修复提交：`d42552adb6c306eeeca1d4a742e63b3abc05ae73` `ci(WP-0C): fix setup-android packages, drop removed legacy tools package`（单独一笔，仅 `.github/workflows/verify.yml`，保护路径，REVIEW-14）。
- 改动：仅给 `Set up Android SDK` 步骤增加：
  ```yaml
  with:
    packages: 'platform-tools platforms;android-35 build-tools;35.0.0'
  ```
  其余内容一字未动：verify 脚本、其他步骤、四个动作的完整提交 SHA 固定均保持原样。
- 推送：`git push origin agent/WP-0` 成功，`d5f4e32..d42552a  agent/WP-0 -> agent/WP-0`，PR #1 自动更新并重跑。

| 运行 | 提交 | 结果 | 时长 | 关键步骤 |
|---|---|---|---|---|
| `52271992250` | `d42552a` | `completed/success` | job `verify` `2026-12-28T10:04:12Z`–`10:08:17Z` = **245 秒（4 分 05 秒）**；run 约 4 分 14 秒 | `Set up Android SDK` success；`Run verify (full)` success；`Upload verify report` success |
| `52273143126`（监督方签认引用） | `91fcfe2` | `completed/success` | job `verify` **160 秒（2 分 40 秒）**；run `10:11:05Z`–`10:13:51Z` | `Set up Android SDK` success；`Run verify (full)` success；`Upload verify report` success；check run `verify` `conclusion=success` |

- 修复重跑 URL：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52271992250`
- 记录提交重跑 URL：`https://github.com/JasonWu-off/ai-writing-app/actions/runs/52273143126`

## 7. 收尾与解冻

- WP-0C 状态：**已验收／完成**；本收尾只改记录文件，经 `agent/WP-0C-closeout` 分支＋PR 流程提交，不直推 main。
- 收尾记录落仓并合并后，WP-0C 彻底关闭；**WP-2 自此解冻**，按 `TASKS.md` 顺序开工。
- S-1～S-4 的收尾条件不变：S-1 设备级场景在 WP-1 关闭前补完实测记录；S-3 真实接口待需求方在本机未入仓配置中填入 baseURL/key/model（REVIEW-10），之前只做 fixture、不记通过。
- 电脑上遗留的一次性文件（`push-main.cmd`、`push-branch.cmd`、`test-push.cmd`、`shot.ps1`、`screen.png` 等）不入仓库；仓库内未发现这些文件。
