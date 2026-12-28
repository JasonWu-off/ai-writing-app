# STATUS

> 单一进展入口。任何新 session 读本文件＋`TASKS.md`＋`docs/REVIEW.md` 即可接续，不依赖对话记忆。STATUS 与 git 不一致时以 git 为准。
> 只记事实：最后已验证基线 commit、已实施待验收项、阻塞、下一步。自报「完成」不等于验收通过。

## 当前阶段

- **阶段一·地基，进行中**：监督与验收骨架 → 工程基线与四个 spike → 数据层 → 流水线最小竖切 → 增量再结算 A/B 探针（WP-4 为 WP-3 里程碑后的独立闸门）。
- 阶段零文档仅作历史记录；阶段一权威依据为修订任务书、监督方裁定（`docs/REVIEW.md`）与 `docs/DEVELOPMENT-GUIDE.md` v3（REVIEW-05）。
- 最近更新：2026-12-28。

## 基线与分支

| 项 | 值 |
|---|---|
| 最后已验证基线 commit | 监督方复核通过基线 `cd15e04`（WP-0A／0B，2026-12-28 验收结论）；加严整改提交 `95cb0e3` 已本地干净重跑 verify 退出 0，待监督方复核；`main` 仍为 `4d70227`，未合并任何 WP-0 提交 |
| 当前工作分支 | `agent/WP-0`（正式仓库 `D:\DSHWork\ai-writing-app`；`D:\DSHWork\ai-writer` 弃用） |
| 权威文档入仓提交 | `4976171` `docs(WP-0A): add governing documents baseline`（四份文档 SHA-256 与来件一致） |
| 最近已实施包 | WP-1.0：`40ea179` `build(WP-1.0): add Gradle and Android engineering baseline`；本地验证证据 `docs/evidence/phase1/WP-1.0.md` |
| 最后已验证基线 commit（执行方本地） | `40ea1798df2e6c640becf36f6ea449948c2ebd4a`（WP-1.0，干净工作区全量 verify 退出 0；待监督方复核） |
| 远程 | `origin` 尚未添加；目标仓库 `https://github.com/JasonWu-off/ai-writing-app`（空仓可达）。**阻塞**：本机未发现机器账号 `jasonwu-dsh` 的可用 PAT（`gh` 未登录；已存通用凭据 `x-access-token` 验证返回 401）；待需求方在本机凭据存储录入后按 REVIEW-13 顺序推送 |

## 工作包状态（事实口径）

| 包 | 状态 | 说明 |
|---|---|---|
| WP-0A | 已验收（监督方 2026-12-28） | 四份权威文档原样入仓（`4976171`）；`AGENTS.md`（`b70302f`）、`docs/PROTECTED-PATHS.md`（`f915691`）、`docs/REVIEW.md`／`docs/ORIGINS.md`（`356e78d`）、`.gitignore`/`.gitattributes`/`README.md`/`TASKS.md`/`STATUS.md`/证据（`a166c1f`）；REVIEW-11 已追认通过 |
| WP-0B | 已验收（监督方 2026-12-28），加严整改待复核 | `verify` 骨架＋gitleaks v8.30.1 固定校验＋许可证策略＋CI 工作流＋pre-commit 快速子集；监督方复核 `cd15e04` 通过。REVIEW-12 整改：`95cb0e3` 将四个 GitHub Actions 动作固定为完整提交 SHA，提交 `95cb0e3` 干净重跑 verify 退出 0 |
| WP-0C | 进行中／阻塞于本机凭据（未验收） | `.github/CODEOWNERS` 已按交接单落仓：`5e5af08` `ci(WP-0C): add CODEOWNERS for protected paths`（保护路径单独提交，REVIEW-13）；`docs/GITHUB-SETTINGS.md`、`docs/evidence/phase1/WP-0C.md` 已备；未添加 remote、未推送。本机凭据检查：`gh` 未登录；`jasonwu-dsh` 无已存凭据；通用 `x-access-token` 条目对 API 返回 401。需需求方在本机凭据存储录入 `jasonwu-dsh` 的细粒度 PAT（Contents 读写＋Pull requests 读写，仅本仓库），不经对话传递 |
| WP-1.0 | 已实施-待监督方验收 | `40ea179`：Gradle 8.11.1 wrapper、AGP 8.7.3、Kotlin 2.0.21、Licensee 1.14.1、`:app` 最小启动壳＋单测；`compileSdk 35`（本轮经 sdkmanager 安装 android-35）、`targetSdk 34`、`minSdk 26`；干净工作区 `bash ./verify` 退出 0（build/unit/lint/license/gitleaks PASS，tokens/screenshot/arch/connected 如实 SKIP） |
| S-1～S-4 | 未开始 | 待按 TASKS.md 顺序执行；时间盒与判据已冻结 |
| WP-2、WP-3、WP-4 | 未开始 | 未拿到远程地址前不开始 WP-2 及以后 |

## 已验证事实

- 正式仓库 `D:\DSHWork\ai-writing-app`：`main` 停在 `4d70227`（阶段零 7 笔，无 remote）；当前 `agent/WP-0` 含 WP-0A／0B 提交；本地 git 身份 `DSHWork Agent <agent@dshwork.local>`（仓库本地配置）。
- 四份权威文档入仓后与来件 SHA-256 一致（完整值见 `docs/evidence/phase1/WP-0A.md`）。
- WP-0A：六件套齐备并纳入版本控制；WP-0A 提交均带 `(WP-0A)`（见 `git log`）。
- WP-0B 本地验证（在代码基线 `af30580` 上）：
  - `bash ./verify` 全量退出 0，`dirty: false`；`env` PASS、`gitleaks` PASS（v8.30.1，全历史，0 泄漏）；其余阶段按约定 `SKIP`，无未引入阶段报 PASS。
  - 干净 detached worktree 全量退出 0、`--fast` 退出 0。
  - 负向对照：合成测试密钥（非真实）在 `--fast` 工作区扫描和独立克隆的全历史扫描中均使 verify 退出 1，报告已 redact；清理后恢复 0。临时克隆已删除。
- 工具链：按 REVIEW-04 已安装固定版本 Eclipse Temurin JDK `17.0.21.1+2` 到 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（非仓库）；gitleaks v8.30.1 由 verify 自动下载到 `.tools/` 并校验 SHA-256；Android SDK 位于 `C:\Users\shouj\AppData\Local\Android\Sdk`（platforms android-34/35/36，build-tools 34/35/36；android-35 于 WP-1.0 用 sdkmanager 安装）。WP-1.0 已固定 Gradle `8.11.1`、AGP `8.7.3`、Kotlin `2.0.21`、Licensee `1.14.1`；`gradlew --version` 实测 Launcher JVM 17.0.21.1。详见 `docs/TOOLCHAIN.md`。
- WP-1.0 本地验证（`40ea179`，干净工作区）：`bash ./verify` 退出 0、`dirty: false`；build PASS（`app-debug.apk` 9,435,678 字节）；unit PASS（`AppInfoTest` 1 用例 0 失败）；lint PASS（0 errors, 3 warnings：OldTargetApi/DataExtractionRules/MissingApplicationIcon）；license PASS（Licensee androidDebug/androidRelease）；gitleaks PASS；其余阶段如实 SKIP。首次因 compileSdk 34 与 core-ktx 1.15.0 要求 ≥35 失败，已安装 android-35 并改 compileSdk 35 后通过（见证据）。
- `gh auth status` 未登录任何 GitHub 主机（远程与凭据待需求方）；GitHub Actions 工作流尚未在服务器实际运行。

## 未决／阻塞

- **WP-0C 阻塞**：远程仓库已建且可达，但本机没有可用的 `jasonwu-dsh` PAT（已存 `x-access-token` 凭据验证 401，且账号不符）。需求方在本机凭据存储录入后，执行方按 REVIEW-13：`git remote add origin` → 推 `main` 基线（仅保护生效前一次）→ 推 `agent/WP-0` → 开 PR → 配合监督方三项实测。三项通过前保持「进行中」，不得记通过。
- **WP-1 真实接口实测**：S-3 需需求方在本机未入仓配置中填 baseURL/key/model（REVIEW-10），等待期间只做 fixture 部分，不记通过。
- WP-2 及以后仍须等 WP-0C 完成（含分支保护实测）后开工；S-1～S-4 可在本地继续。

## 下一步

1. **等待需求方**：在本机凭据存储录入机器账号 `jasonwu-dsh` 的细粒度 PAT（仅本仓库，Contents 读写＋Pull requests 读写），然后告知「凭据已就绪」；执行方将先以不打印内容方式验证身份与权限，再执行 REVIEW-13 的推送与开 PR。
2. WP-1.0 已实施（`40ea179`）待监督方验收；S-1～S-4 可按 TASKS.md 继续（本地，S-3 真实接口实测需需求方配置）；WP-2 及以后等 WP-0C 完成。
3. 监督方在 main 落仓后配置保护（清单见 `docs/GITHUB-SETTINGS.md`），并实测三项：直推 main 被拒；PR 上 CI `verify` 实跑；CODEOWNERS 批准前 PR 不可合并。
