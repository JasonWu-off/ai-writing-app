# GITHUB-SETTINGS — 仓库侧配置清单（WP-0C）

> 依据：阶段一任务书 §1.5；DEVELOPMENT-GUIDE v3 §12.10、§17-2；监督方《WP-0C 交接单》（REVIEW-13）。
> 本文件是需求方/监督方在 GitHub 侧执行的清单；执行方（`jasonwu-dsh`）不修改仓库设置，只配合验证。

## 1. 已确认的前置参数

| 项 | 值 |
|---|---|
| 仓库 | `https://github.com/JasonWu-off/ai-writing-app`（公开，初始为空） |
| 需求方/监督方账号（CODEOWNERS） | `JasonWu-off` |
| 执行方机器账号 | `jasonwu-dsh`（Write 权限、已接受协作者邀请）；提交身份保持 `DSHWork Agent <agent@dshwork.local>` |
| 默认分支 | `main` |
| CODEOWNERS | `.github/CODEOWNERS`（提交 `5e5af086443f665c32d1ea351e3153c340c56232`，保护路径逐项 `@JasonWu-off`） |

## 2. 推送顺序（执行方，按交接单）

1. 凭据由需求方在本机凭据存储录入 `jasonwu-dsh` 的细粒度 PAT（仅本仓库；Contents 读写＋Pull requests 读写）；不经过对话、仓库、日志。
2. 执行方本地准备 `.github/CODEOWNERS` 并提交到 `agent/WP-0`（已完成）。
3. `git remote add origin https://github.com/JasonWu-off/ai-writing-app.git`。
4. 以机器账号推送 `main` 基线：`git push origin main`（只推现有 `4d70227` 历史；**保护生效前仅此一次，之后不再直推 main**）。
5. 推送工作分支：`git push -u origin agent/WP-0`。
6. 开 PR：`gh pr create --repo JasonWu-off/ai-writing-app --base main --head agent/WP-0 ...`（base `main` ← head `agent/WP-0`）。

## 3. 监督方配置 main 分支保护（在 main 落仓后执行）

在 GitHub 仓库 Settings → Branches / Rulesets 对 `main` 设置（公开仓库可用的分支保护）：

- [ ] Require a pull request before merging：开启；Required approvals 至少 1；开启 **Require review from Code Owners**（保护路径需 `@JasonWu-off` 批准）；Dismiss stale pull request approvals when new commits are pushed。
- [ ] Require status checks to pass before merging：必需检查 `verify`（来自 `.github/workflows/verify.yml` 的 job `name: verify`）；可同时要求分支必须为最新。
- [ ] Require conversation resolution before merging。
- [ ] Do not allow bypassing the above settings（管理员同样受限）；不允许直接推送 `main`。
- [ ] Block force pushes；Restrict deletions（禁止删除 main / 强推重写）。
- [ ] 协作者 `jasonwu-dsh` 仅 Write；`JasonWu-off` 为 Admin/维护者并持有 CODEOWNERS 批准与合并权。
- [ ] Actions 权限：允许运行仓库内工作流；默认 `GITHUB_TOKEN` 只读（工作流已声明 `contents: read`）。
- [ ] 不配置任何仓库 Secret 存 API key；真实模型 key 只在本机 App 未入仓配置中。

## 4. WP-0C 验收实测（监督方执行，三项全过才记完成）

1. **直推 main 被拒**：在普通克隆中以 `jasonwu-dsh` 凭据执行 `git push origin HEAD:main`，GitHub 拒绝（protected branch / review required 等）；不得实际改变 main。
2. **CI 实跑**：PR 上 `verify` 工作流实际运行并成功，报告含 commit 与 JDK/AGP/Kotlin/gitleaks 指纹；Actions 日志可核。
3. **CODEOWNERS 生效**：PR 中保护路径改动在 `@JasonWu-off` 批准前不可合并（合并按钮被禁用或 GitHub 报 requires review from code owners）；批准后方可合并。
4. 干净克隆 + 干净 worktree 各跑 `bash ./verify` 退出 0（WP-0 验收的服务器侧复核）。
5. 结果记录到 `docs/evidence/phase1/WP-0C.md`，STATUS/TASKS 才可把 WP-0C 改为「已验收」。

## 5. 备注

- `main` 基线推送后到分支保护生效前存在窗口，监督方应尽快配置；执行方在该窗口内也不得向 main 追加任何提交。
- 若 GitHub 免费公开仓库的分支保护界面与上述条目名称略有差异（如 Rulesets 改为 "Require approvals" / "Require review from specific teams"），按等价强度配置并在证据中记录实际条目。
- 首次推送后若 CI 在 ubuntu 环境暴露问题（如 `android-actions/setup-android` 安装 SDK 的平台/构建工具差异），修复只能走 `agent/*` 分支 + PR；保护路径改动仍需单独提交与 REVIEW。
