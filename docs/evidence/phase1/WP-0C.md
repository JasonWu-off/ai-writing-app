# WP-0C 证据记录：GitHub 侧交付与验收

- 日期：2026-12-28
- 分支：`agent/WP-0`
- 当前状态：**进行中／阻塞于本机凭据** —— 不得记为通过

## 1. 已完成的本地准备

| 项 | 结果 |
|---|---|
| CODEOWNERS 内容 | `.github/CODEOWNERS`，按 `docs/PROTECTED-PATHS.md` 清单逐项列 `@JasonWu-off`（含保护目录通配） |
| 提交 | `5e5af086443f665c32d1ea351e3153c340c56232` `ci(WP-0C): add CODEOWNERS for protected paths`（仅该文件，保护路径单独提交；REVIEW-13） |
| 监督方参数 | 仓库 `https://github.com/JasonWu-off/ai-writing-app`；CODEOWNERS 账号 `JasonWu-off`；执行方机器账号 `jasonwu-dsh`（Write 已确认） |
| 仓库可达性 | `https://github.com/JasonWu-off/ai-writing-app` HTTP 200；`git ls-remote --heads` 返回空（远程确为空仓） |
| 本地 main | `4d70227`（阶段零 7 笔提交），未改动；`agent/WP-0` 当前 HEAD 见 `git log` |
| 远程配置 | 尚未 `git remote add origin`（待凭据可用后按交接单顺序执行） |

## 2. 凭据可用性检查（不打印任何凭据内容）

检查方式：`git credential fill` 仅判断是否解析到密码并读取用户名；`gh auth status`；`cmdkey /list` 仅看目标/用户名；GCM `github list` 仅列出账号。**未打印、未记录任何令牌明文**。

| 检查 | 结果 |
|---|---|
| `gh auth status` | 未登录任何 GitHub 主机 |
| 环境变量 `GH_TOKEN`／`GITHUB_TOKEN` | 均未设置 |
| Git 凭据管理器已存账号 | `GitHubAres`、`x-access-token`（通用 github.com 目标用户名为 `x-access-token`，存在密码） |
| 以 `jasonwu-dsh` 为用户名查询本机凭据 | 未解析到（`password_present=False`） |
| 已存 `x-access-token` 凭据身份验证 | 对 `https://api.github.com/user` 以 `token`／`Bearer`／Basic 三种方式均返回 `401`（不可用／已过期，且不能证明为 `jasonwu-dsh`） |

**结论**：本机尚未具备交接单要求的 `jasonwu-dsh` 细粒度 PAT 可用凭据。按交接单第 1 条，在需求方于本机凭据存储录入可用 PAT 之前，只做本地准备；不推送、不修改远程、不冒用其他账号凭据。未向对话索要明文。

## 3. 待执行（凭据可用后，按顺序）

1. 重新以不打印内容方式验证凭据身份为 `jasonwu-dsh`、对目标仓库具备 Contents 读写＋Pull requests 读写。
2. `git remote add origin https://github.com/JasonWu-off/ai-writing-app.git`。
3. `git push origin main`：仅推送现有 `4d70227` 历史到远程 main（保护生效前的一次性基线推送；此后不再直推 main）。
4. `git push -u origin agent/WP-0`。
5. `gh pr create --repo JasonWu-off/ai-writing-app --base main --head agent/WP-0`，开 PR 并通知监督方。
6. 配合监督方三项实测：直推 main 被拒；PR 上 `verify` CI 实际运行；CODEOWNERS 批准前 PR 不可合并。三项通过后才在本文件记录完成并更新 STATUS/TASKS。

## 4. 当前阻塞与不越界声明

- 阻塞原因：本机无 `jasonwu-dsh` 可用 PAT（详见 §2）；需需求方在小号设置页创建细粒度 PAT 后在本机凭据存储中录入，执行方不索取、不接触明文。
- WP-0C 仍为「待验收」；WP-2 及以后不开工。S-1～S-4 属 WP-1，不受影响，可继续按 TASKS.md 推进。
