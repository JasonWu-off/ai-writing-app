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
| 最后已验证基线 commit | `4d70227`（`main`，阶段零收尾；7 笔历史保留） |
| 当前工作分支 | `agent/WP-0`（正式仓库 `D:\DSHWork\ai-writing-app`；`D:\DSHWork\ai-writer` 弃用） |
| 权威文档入仓提交 | `4976171` `docs(WP-0A): add governing documents baseline`（四份文档 SHA-256 与来件一致，见 `docs/evidence/phase1/WP-0A.md`） |
| 远程 | 未配置。需求方建 GitHub 公开仓库后提供 URL、机器账号受限凭据、CODEOWNERS 用户名（REVIEW-03） |

## 工作包状态（事实口径）

| 包 | 状态 | 说明 |
|---|---|---|
| WP-0A | 已实施-待监督方验收 | 四份权威文档原样入仓；`AGENTS.md`、`STATUS.md`、`TASKS.md`、`docs/PROTECTED-PATHS.md`、`docs/REVIEW.md`、`docs/ORIGINS.md`、`.gitignore`、`.gitattributes`、`README.md`；保护路径首次创建申请见 REVIEW-11（待追认） |
| WP-0B | 未开始 | 下一步：`verify` 骨架、gitleaks/许可证配置、CI、pre-commit 快速子集 |
| WP-0C | 待需求方建仓（未验收） | GitHub 侧配置与服务器保护验收未做；不得记通过 |
| WP-1.0、S-1～S-4 | 未开始 | 待 WP-0B 完成后按 TASKS.md 开工；时间盒与判据已冻结 |
| WP-2、WP-3、WP-4 | 未开始 | 未拿到远程地址前不开始 WP-2 及以后 |

## 已验证事实

- 正式仓库 `D:\DSHWork\ai-writing-app` 阶段零有 7 笔提交，`main` 干净、无 remote；本地 git 身份为 `DSHWork Agent <agent@dshwork.local>`（仓库本地配置）。
- 四份权威文档入仓后工作区内容与来件 SHA-256 一致：`DEVELOPMENT-GUIDE.md` `A66DD38A…D2911B`、`DEPENDENCY-FINAL.md` `3ED0C35E…2799E63`、`EXECUTION-SAFEGUARDS-FINAL.md` `1E1819D8…C4161E`、`RISK-REGISTER.md` `9ED6418D…5D1E67E`（完整值见 WP-0A 证据）。
- 本机工具链（2026-12-28 探测）：`git`、`adb`、`gh`、`node`、Git Bash 可用；`java`、`gradle`、`gitleaks` 不在 PATH，`JAVA_HOME`/`ANDROID_HOME` 未设；Android SDK 位于 `C:\Users\shouj\AppData\Local\Android\Sdk`（platforms android-34/36、build-tools 34/35/36）；常见路径未找到 Android Studio JBR；已按 REVIEW-04 安装固定版本 Temurin JDK `17.0.21.1+2` 到 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（非仓库内）；gitleaks 与 Gradle 待 WP-0B／WP-1.0 处理。
- `gh auth status` 未登录任何 GitHub 主机（远程与凭据待需求方）。

## 未决／阻塞

- **非阻塞（本地）**：REVIEW-03 等待需求方建公开仓库与凭据；REVIEW-11 等待监督方追认 WP-0 保护路径首次创建。
- **WP-0C 未验收**：远程分支保护、干净克隆 verify、直推 main 被拒均待远程建仓后补做。
- **WP-1 真实接口实测**：S-3 需需求方在本机未入仓配置中填 baseURL/key/model（REVIEW-10），等待期间只做 fixture 部分，不记通过。
- 暂无其他阻塞；四份文档全文复核未见需新开 REVIEW 的未决冲突（复核结论登记在 `docs/REVIEW.md`）。

## 下一步

1. 监督方审阅 `agent/WP-0` 上的 WP-0A 提交与 REVIEW-11。
2. 执行 WP-0B：`verify` 骨架与门禁；完成后更新本文件与 TASKS 并提交。
3. 执行 WP-1.0 工程基线与 S-1～S-4；其间等需求方提供远程 URL／凭据后补做 WP-0C 并推送 `agent/WP-0` 开 PR。
