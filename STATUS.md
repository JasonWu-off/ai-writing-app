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
| 最后已验证基线 commit | `4d70227`（`main`，阶段零收尾；7 笔历史保留）；`agent/WP-0` 上的 WP-0A／0B 尚未合并，不算已验证基线 |
| 当前工作分支 | `agent/WP-0`（正式仓库 `D:\DSHWork\ai-writing-app`；`D:\DSHWork\ai-writer` 弃用） |
| 权威文档入仓提交 | `4976171` `docs(WP-0A): add governing documents baseline`（四份文档 SHA-256 与来件一致） |
| 最近已实施包 | WP-0B：`b69e0b9` verify 骨架、`5f2ea48` 扫描/许可证配置、`af30580` CI/pre-commit；本地验证证据 `docs/evidence/phase1/WP-0B.md` |
| 远程 | 未配置。需求方建 GitHub 公开仓库后提供 URL、机器账号受限凭据、CODEOWNERS 用户名（REVIEW-03） |

## 工作包状态（事实口径）

| 包 | 状态 | 说明 |
|---|---|---|
| WP-0A | 已实施-待监督方验收 | 四份权威文档原样入仓（`4976171`）；`AGENTS.md`（`b70302f`）、`docs/PROTECTED-PATHS.md`（`f915691`）、`docs/REVIEW.md`／`docs/ORIGINS.md`（`356e78d`）、`.gitignore`/`.gitattributes`/`README.md`/`TASKS.md`/`STATUS.md`/证据（`a166c1f`）；保护路径首次创建申请 REVIEW-11（待追认） |
| WP-0B | 已实施-待监督方验收 | `verify` 骨架＋gitleaks v8.30.1 固定校验＋许可证策略＋CI 工作流＋pre-commit 快速子集；本地干净工作区全量／快速／--stage 与正负向对照已完成，证据 `docs/evidence/phase1/WP-0B.md` |
| WP-0C | 待需求方建仓（未验收） | GitHub 侧配置与服务器保护验收未做；不得记通过 |
| WP-1.0、S-1～S-4 | 未开始 | 待按 TASKS.md 执行；时间盒与判据已冻结 |
| WP-2、WP-3、WP-4 | 未开始 | 未拿到远程地址前不开始 WP-2 及以后 |

## 已验证事实

- 正式仓库 `D:\DSHWork\ai-writing-app`：`main` 停在 `4d70227`（阶段零 7 笔，无 remote）；当前 `agent/WP-0` 含 WP-0A／0B 提交；本地 git 身份 `DSHWork Agent <agent@dshwork.local>`（仓库本地配置）。
- 四份权威文档入仓后与来件 SHA-256 一致（完整值见 `docs/evidence/phase1/WP-0A.md`）。
- WP-0A：六件套齐备并纳入版本控制；WP-0A 提交均带 `(WP-0A)`（见 `git log`）。
- WP-0B 本地验证（在代码基线 `af30580` 上）：
  - `bash ./verify` 全量退出 0，`dirty: false`；`env` PASS、`gitleaks` PASS（v8.30.1，全历史，0 泄漏）；其余阶段按约定 `SKIP`，无未引入阶段报 PASS。
  - 干净 detached worktree 全量退出 0、`--fast` 退出 0。
  - 负向对照：合成测试密钥（非真实）在 `--fast` 工作区扫描和独立克隆的全历史扫描中均使 verify 退出 1，报告已 redact；清理后恢复 0。临时克隆已删除。
- 工具链：按 REVIEW-04 已安装固定版本 Eclipse Temurin JDK `17.0.21.1+2` 到 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（非仓库）；gitleaks v8.30.1 由 verify 自动下载到 `.tools/` 并校验 SHA-256；Android SDK 位于 `C:\Users\shouj\AppData\Local\Android\Sdk`（platforms android-34/36，build-tools 34/35/36）。Gradle/AGP/Kotlin 版本在 WP-1.0 固定。详见 `docs/TOOLCHAIN.md`。
- `gh auth status` 未登录任何 GitHub 主机（远程与凭据待需求方）；GitHub Actions 工作流尚未在服务器实际运行。

## 未决／阻塞

- **非阻塞（本地）**：REVIEW-03 等待需求方建公开仓库与凭据；REVIEW-11 等待监督方追认 WP-0 保护路径首次创建。
- **WP-0C 未验收**：远程分支保护、干净克隆 verify、直推 main 被拒均待远程建仓后补做；CI 实际运行结果待补。
- **待监督方确认（非阻塞）**：`docs/TOOLCHAIN.md` 中 GitHub Actions 使用 `@v4`／`@v3` 标签而非提交 SHA 固定，如需固定走保护路径申请。
- **WP-1 真实接口实测**：S-3 需需求方在本机未入仓配置中填 baseURL/key/model（REVIEW-10），等待期间只做 fixture 部分，不记通过。
- 暂无其他阻塞；四份文档全文复核未见需新开 REVIEW 的未决冲突（复核结论登记在 `docs/REVIEW.md`）。

## 下一步

1. 监督方审阅 `agent/WP-0` 上的 WP-0A／0B 提交、证据与 REVIEW-11，在干净 worktree 重跑 `bash ./verify`。
2. 按 TASKS.md 进入 WP-1.0 工程基线（0.5 天），随后 S-1～S-4；其间等需求方提供远程 URL／凭据后补做 WP-0C、推送 `agent/WP-0` 并开 PR。
3. WP-0C 的服务器保护验收与 CI 实跑在远程就绪前保持「待验收」，不写成通过。
