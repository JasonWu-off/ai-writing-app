# WP-0B 证据记录：verify 骨架与门禁

- 日期：2026-12-28
- 分支：`agent/WP-0`
- 被测提交（本文档提交前的代码基线）：`af305805924db19d9760efb2127fefcd7993dbd4`
- 状态：已实施，待监督方验收（CI 尚未在 GitHub 实际运行，WP-0C 待远程建仓）

## 1. 交付物

| 提交 | 内容 |
|---|---|
| `b69e0b9` `ci(WP-0B): add verify entry skeleton` | `verify`、`scripts/verify/bootstrap-gitleaks.sh`、`scripts/verify/check-theme-literals.sh` |
| `5f2ea48` `ci(WP-0B): add secret scan and license policy configuration` | `.gitleaks.toml`、`config/license-allowlist.txt` |
| `af30580` `ci(WP-0B): add CI workflow and pre-commit fast subset` | `.github/workflows/verify.yml`、`.pre-commit-config.yaml` |

保护路径文件哈希（SHA-256，提交前快照，供监督方仓库外对账）：

| 文件 | SHA-256 |
|---|---|
| `verify` | `1c8bb60f9bf99341b06c1df22a73eb4218d32fb6d1bf5cadf2fee99bf4273eb9` |
| `scripts/verify/bootstrap-gitleaks.sh` | `2319cdfd9b7b79f66a86fa4f6177c6422959cffafeb0820f1955df6de4a24b43` |
| `scripts/verify/check-theme-literals.sh` | `5492c14c35d8837e9ead200e6f7cc4c8ad0623c65890d72dc0f315eb4d862874` |
| `.gitleaks.toml` | `94b3961f6c970ed9dda34056f50da75a0f8691876b63e4d8d0ff29716c7fb0a8` |
| `config/license-allowlist.txt` | `31385bc49af39d0c26bf3941226159335907a6848ae4f5a20de6aa72a71ba33e` |
| `.pre-commit-config.yaml` | `0222130796f22ef066511ed14622d12bebc84d32776b23bb44036806119addb2` |
| `.github/workflows/verify.yml` | `e08dcfe31d008a277093b538c9719abdada9c326fa6bd673a56a67833f88cd4a` |

## 2. 正向验证

### 2.1 主线工作区（`agent/WP-0`，提交 `af30580`，工作区干净）

命令：`& "C:\Program Files\Git\bin\bash.exe" ./verify --report out/wp0b-full.txt`（PowerShell 调用 Git Bash；等价于 `bash ./verify`）

结果：退出码 `0`；报告头 `commit: af305805924db19d9760efb2127fefcd7993dbd4`、`dirty: false`、`mode: full`。

| 阶段 | 结论 |
|---|---|
| env | PASS — JDK `openjdk version "17.0.21.1" 2026-11-17`，`JAVA_HOME=/c/Users/shouj/.dsh/tools/jdk-17.0.21.1+2`；`ANDROID_HOME=/c/Users/shouj/AppData/Local/Android/Sdk`，platforms `android-34 android-36`，build-tools `34.0.0 35.0.0 36.0.0`；Gradle/AGP/Kotlin 标「未锁定（WP-1.0）」 |
| build | SKIP — Gradle 工程尚未引入（自 WP-1.0 引入） |
| unit | SKIP — 同上 |
| lint | SKIP — 同上 |
| tokens | SKIP — tokens 源/生成器尚未引入（自 S-4 引入） |
| screenshot | SKIP — 组件级金图尚未由监督方录制（自 WP-3 引入） |
| arch | SKIP — 架构测试尚未引入（自 S-2 引入） |
| connected | SKIP — Gradle 工程尚未引入（自 S-1 引入） |
| license | SKIP — Licensee 自 WP-1.0 引入 |
| gitleaks | PASS — actual `8.30.1`；config `.gitleaks.toml`；scope full git history；exit 0 |

结论：`RESULT: PASS (exit 0)`。没有把任何未引入阶段记为 PASS。

### 2.2 干净 worktree（`git worktree add --detach D:\DSHWork\verify-wt-wp0b HEAD`）

- 全量 `bash ./verify --report out/wp0b-worktree-full.txt`：退出码 `0`，`commit: af30580…`、`dirty: false`；环境/Gitleaks PASS，其余阶段 SKIP，与 2.1 一致。
- 快速 `bash ./verify --fast --report out/wp0b-worktree-fast.txt`：退出码 `0`；env PASS、gitleaks PASS（工作区扫描，不扫历史）。
- 说明：干净 worktree 首次运行由 `bootstrap-gitleaks.sh` 自动下载 gitleaks v8.30.1 到该 worktree 的 `.tools/`（已忽略），SHA-256 校验通过后使用。

## 3. 负向对照

### 3.1 快速模式（工作区密钥扫描）

- 操作：在仓库根目录创建未跟踪文件 `.secret-probe.tmp`，写入一个**合成的、非真实**的 `sk-` 形态测试串（由脚本动态拼接，不记入本文档）。
- 命令：`bash ./verify --fast --report out/wp0b-fast-negative.txt`
- 结果：退出码 `1`；summary `PASS env` / `FAIL gitleaks`；gitleaks `exit=1`；`RESULT: FAIL (exit 1)`。
- 脱敏核对：报告中检索合成串特征，无命中（`--redact` 生效）。
- 清理：删除 `.secret-probe.tmp`；重跑 `--fast` 退出码恢复 `0`（`PASS env` / `PASS gitleaks`）。

### 3.2 全历史（git 模式）

- 操作：在独立临时克隆 `D:\DSHWork\verify-probe-wt`（`git clone --no-hardlinks --branch agent/WP-0`，不污染正式仓库对象库）中新增 `docs/gitleaks-probe.md`，写入另一个合成的 `sk-` 形态测试串并提交（临时提交 `b9aa7c9 test: synthetic secret probe`）。
- 命令：`bash ./verify --stage gitleaks --report out/probe-full.txt`
- 结果：退出码 `1`；gitleaks 输出 `leaks found: 1`；summary `PASS env` / `FAIL gitleaks`；`RESULT: FAIL (exit 1)`。合成串在报告中不可见（redact 生效）。
- 快速模式对照：同一临时克隆 `bash ./verify --fast` 退出码亦为 `1`（工作区扫描同时命中）。
- 清理：整个临时克隆已删除；正式仓库未引入该提交或文件。

## 4. 冻结接口与约定落实

- `bash ./verify`、`--fast`、`--stage <name>`、`--report <path>` 全部实现；未知参数或非法阶段返回退出码 2 并打印用法。
- 报告头部：`timestamp_utc`、`commit`、`branch`、`dirty`、`mode`、`selected_stage`、`report`、`gitleaks_pinned`；env 阶段输出 JDK/Android SDK/Gradle wrapper/AGP/Kotlin/OS/gitleaks 版本指纹。
- 只检查不自动修复；不修改源码。tokens 阶段的「重生成后漂移即红」为 S-4 预置实现，当前因 tokens 未引入而 SKIP；主题字面量 grep 脚本 `check-theme-literals.sh` 已就位，零命中通过。
- `license` 阶段在 Gradle 工程引入后要求 `config/license-allowlist.txt` 非空并运行 `./gradlew licensee`；当前 SKIP。
- pre-commit 配置仅调用 `--fast` 作反馈；门禁是 CI 与监督方重跑的 `bash ./verify` 全量。

## 5. 未完成／待监督方

1. GitHub Actions 工作流尚未在服务器实际运行（无远程，WP-0C 待需求方建仓后补做）；本地 ubuntu 行为未实测，本地 Windows Git Bash 行为已实测。
2. 保护路径首次创建申请（REVIEW-11）待监督方追认。
3. WP-1.0 引入 Gradle 工程后，build/unit/lint/license 阶段将转为必需；届时若任务名或工具配置需调整 `verify`，按保护路径申请修改。
4. `docs/TOOLCHAIN.md` 是否接受第三方动作标签（`@v4`/`@v3`）而非提交 SHA 固定，待监督方确认。——**已由监督方裁定加严（REVIEW-12），见 §6，已闭环。**

## 6. 监督验收与加严整改（REVIEW-12，2026-12-28）

监督方独立复核结论：WP-0A／WP-0B 通过（复核基线 `cd15e042e1dceebc103c3fe11451abadb81edee0`）；REVIEW-11 追认保护路径首次创建；WP-0C 维持待验收；放行 WP-1.0 与 S-1～S-4。

加严整改落实：

- 提交：`95cb0e3d843ea7b0b79162853b1b6057d6d996f5` `ci(WP-0B): pin GitHub Actions to full commit SHAs`（仅 `.github/workflows/verify.yml`，独立保护路径提交）。
- 固定值（2026-12-28 `git ls-remote` 解析各上游标签指向）：
  - `actions/checkout@11d5960a326750d5838078e36cf38b85af677262`（v4）
  - `actions/setup-java@cf277c60eb25467037889841efdb72551f06f6c3`（v4）
  - `android-actions/setup-android@9fc6c4e9069bf8d3d10b2204b1fb8f6ef7065407`（v3）
  - `actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02`（v4）
- 工作流 SHA-256（整改后）：`726c89ca1d3f11460bcac07d92240d9c987e127d5d7b0d9df49a472f05b7da91`。
- 验证：在提交 `95cb0e3` 的干净工作区重跑 `bash ./verify --report out/wp0b-post-pin.txt`，退出码 `0`、`commit: 95cb0e3d843ea7b0b79162853b1b6057d6d996f5`、`dirty: false`；env PASS、gitleaks PASS（全历史 0 泄漏），其余阶段如实 SKIP，`RESULT: PASS (exit 0)`。
- 工作流仍未在 GitHub 服务器实际运行（无远程）；随 WP-0C 首个 PR 验收。
