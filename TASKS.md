# TASKS — 阶段一工作包清单

> 冻结日期：2026-12-28（监督方确认，见 `docs/REVIEW.md` REVIEW-00/07/08/09）。
> 本清单规定每个工作包的目标、允许路径、范围外、验收命令与状态。修改判据、时间盒、verify 接口或允许路径，按保护路径申请（在 `docs/REVIEW.md` 提出）。
> 状态：`未开始` / `进行中` / `已实施-待监督方验收` / `已验收` / `阻塞`。只有监督方重跑 verify＋（如需要）真机装跑后才可写「已验收」。
> 自动化政策已落仓（`docs/AUTOMATION.md`，PR 编号待回填）；协作方式切换为 Issue 驱动（详见 `AGENTS.md`「协作方式（自动化，2026-12-28 起）」）。

## 0. 冻结的 verify 接口（REVIEW-09）

```bash
bash ./verify                      # 全量：env→build→unit→lint→tokens→screenshot→arch→connected→license→gitleaks
bash ./verify --fast               # pre-commit 快速子集：env＋工作区 gitleaks 扫描（无历史、无构建/测试/截图）
bash ./verify --stage <name>       # 单阶段：env|build|unit|lint|tokens|screenshot|arch|connected|license|gitleaks
bash ./verify --report <path>      # 报告输出路径（默认 out/verify-report.txt）
```

- 退出码即结论；只检查不自动修复。报告含基线 commit 哈希、工作区是否脏、时间戳与环境指纹（OS、JDK、Gradle、AGP、Kotlin、gitleaks 等）。
- 尚无产物的阶段打印 `SKIP: <阶段> — 自 <WP> 引入`，**不打印 PASS**；产物一经引入，该阶段即为必需，失败整次 verify 非零退出。
- `--fast` 只作提交前反馈，不作门禁。`connected` 为设备/模拟器阶段，无设备时 SKIP 不阻塞全量结论；S-1 设备级场景在 WP-1 关门前必须补齐实测记录（REVIEW-04）。
- 干净 worktree 重跑一致；`verify`、`scripts/verify/**`、`.gitleaks.toml` 等为保护路径。

## 1. 阶段一范围外（做了算违规）

编辑器完整审稿面与多候选；第二个及以后题材包；结构修订增强版；端侧 embedding；段落级来源切分（只到正文版本级）；导出定稿打磨（docx/GBK）；一键直投平台；云同步；应用商店事宜；任何计划外「顺手优化」或提前实现后续阶段功能。阶段一 UI 只做竖切必需：开书向导、创作控制台、审阅包确认页的最小查看/确认界面。

## 2. 工作包总览

| 包 | 目标摘要 | 时间盒 | 状态 |
|---|---|---|---|
| WP-0A | 三件套、保护路径清单、REVIEW、出处登记表、仓库卫生 | 半日量级 | 已验收（2026-12-28） |
| WP-0B | `verify` 骨架、gitleaks/许可证配置、CI、pre-commit 快速子集 | 半日量级 | 已验收（2026-12-28）；REVIEW-12 整改 `95cb0e3` 待监督方复核 |
| WP-0C | GitHub 侧交付物（CODEOWNERS、保护配置清单、验收记录）；推送与服务器保护验收 | 半日量级 | **已验收／完成（监督方 2026-12-28 晚签认）**；PR #1 合并 `4a4dbdd`，main 25 提交 |
| WP-1.0 | 工程基线：Gradle wrapper、版本目录、最小 app 模块 | 0.5 天 | 已实施-待监督方验收 |
| WP-1 S-1 | datastore-tink 兼容 spike | 0.5 天 | 未开始 |
| WP-1 S-2 | Konsist 兼容 spike | 0.5 天 | 未开始 |
| WP-1 S-3 | 自定义模型 API 实测 spike | 0.5 天实践 | 未开始 |
| WP-1 S-4 | tokens 生成器二选一 | 对比 0.5 天＋落地 0.5 天 | 未开始 |
| WP-2.0～2.7 | 数据层 §6.1 全数据域＋迁移＋不变量＋伏笔状态机＋备份 | 按半日再拆 | 未开始（**已解冻**：监督方 2026-12-28 收尾单；收尾 PR 合并、WP-0C 彻底关闭后按顺序开工） |
| WP-3.1～3.8 | 10 章最小竖切＋最小 UI＋四件套验收＋工期重估 | 按半日再拆 | 未开始 |
| WP-4A／4B | 增量再结算 A/B 探针＋结论 ADR | 固定 2 天（含标注） | 未开始 |

**闸门顺序**：WP-0A → WP-0B →（本地并行 WP-1.0 → 四个 spike）→ WP-0C 验收（已完成）→ WP-2 → WP-3（四件套）→ 第一里程碑工期重估 → WP-4（独立闸门）→ 阶段一关门以 WP-4 ADR 落档为准。监督方 2026-12-28 收尾单确认：WP-0C 签认完成后 WP-2 自此解冻，按本清单顺序开工；S-1 设备级场景在 WP-1 关闭前补完实测，S-3 真实接口待需求方本机未入仓配置。

---

## 3. WP-0 仓库与监督骨架

### WP-0A 落仓三件套＋保护路径清单（状态：已验收 2026-12-28）

- 目标：`AGENTS.md`（永久规则：任务书硬条款摘要＋零复制＋key 纪律）；`STATUS.md`（最后已验证基线＋下一步，只记事实）；`TASKS.md`（本文件）；`docs/PROTECTED-PATHS.md`；`docs/REVIEW.md`（含监督方裁定）；`docs/ORIGINS.md`；`.gitignore`、`.gitattributes`、`README.md`；四份权威文档原样入仓。
- 允许路径：`AGENTS.md`、`STATUS.md`、`TASKS.md`、`docs/PROTECTED-PATHS.md`、`docs/REVIEW.md`、`docs/ORIGINS.md`、`docs/DEVELOPMENT-GUIDE.md`、`docs/DEPENDENCY-FINAL.md`、`docs/EXECUTION-SAFEGUARDS-FINAL.md`、`docs/RISK-REGISTER.md`、`docs/evidence/phase1/WP-0A.md`、`README.md`、`.gitignore`、`.gitattributes`。
- 范围外：任何 Gradle／Kotlin／产品代码；verify 实现（属 WP-0B）；修改阶段零文档内容；修改四份权威文档内容。
- 验收命令：
  ```powershell
  cd D:\DSHWork\ai-writing-app
  @('AGENTS.md','STATUS.md','TASKS.md','docs/PROTECTED-PATHS.md','docs/REVIEW.md','docs/ORIGINS.md') | ForEach-Object { "$_ => $(Test-Path $_)" }   # 六项全部 True
  git ls-files -- 'AGENTS.md' 'STATUS.md' 'TASKS.md' 'docs/PROTECTED-PATHS.md' 'docs/REVIEW.md' 'docs/ORIGINS.md' 'docs/DEVELOPMENT-GUIDE.md' 'docs/DEPENDENCY-FINAL.md' 'docs/EXECUTION-SAFEGUARDS-FINAL.md' 'docs/RISK-REGISTER.md'
  git log --format='%s' -n 20   # WP-0A 提交均带 (WP-0A)
  ```
- 通过判据：六件套与四份权威文档均在版本控制；权威文档 SHA-256 与来件一致（见 `docs/evidence/phase1/WP-0A.md`）；提交信息带工作包 ID 且符合 Conventional Commits；无密钥/真实配置入仓。

### WP-0B `verify` 骨架＋门禁（状态：已验收 2026-12-28；REVIEW-12 整改 `95cb0e3` 待监督方复核）

- 目标：`verify` 单入口（全量/--fast/--stage/--report），env 阶段定位并打印 JDK/SDK/Gradle/gitleaks 等指纹；gitleaks 全历史扫描（固定版本＋校验和）；许可证 allowlist 策略；CI 工作流；pre-commit 快速子集；骨架对尚无产物的阶段报 SKIP。
- 允许路径：`verify`、`scripts/verify/**`、`.gitleaks.toml`、`config/license-allowlist.txt`、`.pre-commit-config.yaml`、`.github/workflows/verify.yml`、`docs/TOOLCHAIN.md`、`docs/evidence/phase1/WP-0B.md`、`STATUS.md`、`TASKS.md`、`docs/REVIEW.md`（仅保护路径申请状态）。
- 范围外：写任何产品代码或 Gradle 工程（属 WP-1.0）；自动修复；把 `--fast` 当门禁；把尚未引入的阶段记为 PASS。
- 验收命令与判据：
  ```bash
  bash ./verify --report out/wp0b-full.txt            # 退出 0；gitleaks 阶段 PASS；无产物阶段均 SKIP；报告含 commit/dirty=false/环境指纹
  bash ./verify --fast --report out/wp0b-fast.txt     # 退出 0
  ```
  负向对照：在临时分支向被跟踪文件植入形似真实密钥的测试串（不推送）→ `bash ./verify --stage gitleaks` 必须非零退出；撤销后恢复 0。证据写入 `docs/evidence/phase1/WP-0B.md`（脱敏，不写完整密钥形态）。

### WP-0C GitHub 侧交付物＋验收（状态：已验收／完成，监督方 2026-12-28 晚签认）

- 目标：`.github/CODEOWNERS`（需求方/监督方用户名）；`docs/GITHUB-SETTINGS.md`（main 保护、必需状态检查、保护路径 CODEOWNERS 审批、禁止直推含管理员、PR 流程）；推送 `main` 基线与 `agent/WP-0`；`docs/evidence/phase1/WP-0C.md`。
- 允许路径：`.github/CODEOWNERS`（保护路径，单独提交）、`docs/GITHUB-SETTINGS.md`、`docs/evidence/phase1/WP-0C.md`、`STATUS.md`、`TASKS.md`、`docs/REVIEW.md`。
- 最终事实（2026-12-28 晚）：`CODEOWNERS` `5e5af08`（REVIEW-13）；main 保护由监督方逐项核对并实测；PR #1 三项验收全部通过——①直推 main 被拒 `GH006: Protected branch update failed for refs/heads/main — At least 1 approving review is required`；②CI 实际运行并通过（首次 `52232559364` 因 setup-android 默认 `tools` 包下架失败；修复 `d42552a`（仅增 `packages` 两行，REVIEW-14）→ `52271992250` success，job 245 秒；记录提交 `91fcfe2` → `52273143126` success，job 160 秒）；③批准前 `Merging is blocked`、按钮禁用。监督方以所有者身份批准并合并 PR #1：合并提交 `4a4dbdd`，main 共 25 个提交。
- 凭据定案：经典 PAT 权限 `repo`＋`workflow`；首次漏选 `workflow` 导致分支推送被拒、CI 文件推不上；今后涉及 `.github/workflows` 推送先确认 `workflow` 权限；到期日 **2027-03-28**，到期前需求方续期。
- 状态：**已验收／完成**。本收尾记录经 `agent/WP-0C-closeout` PR 合入后彻底关闭；WP-2 自此解冻。

---

## 4. WP-1 工程基线与四个 spike（判据与时间盒已冻结，REVIEW-08）

统一模板字段：问题／拍板人／时间盒／数字判据／备案路线／证据／决策／复议条件；每项一页报告＋ADR。

### WP-1.0 工程基线（0.5 天，状态：已实施-待监督方验收）

- 目标：Gradle wrapper、版本目录锁定 Kotlin/AGP/Gradle、最小 `app` 模块可编译；模块命名先行 `core:model`、`core:data`、`core:engine`、`feature:*` 等。
- 允许路径：`settings.gradle.kts`、`build.gradle.kts`、`gradle.properties`、`gradle/libs.versions.toml`、`gradlew`、`gradlew.bat`、`gradle/wrapper/**`、`build-logic/**`、`app/**`、`docs/evidence/phase1/WP-1.0.md`、`STATUS.md`、`TASKS.md`。
- 验收命令：`./gradlew --version`；`./gradlew assembleDebug` 退出 0；`bash ./verify --stage build` PASS；`bash ./verify` 退出 0。

### S-1 datastore-tink 兼容（0.5 天）

- 问题：与项目实际 Kotlin/AGP/Gradle 版本依赖解析；Keystore 密钥生成读取；冷重启后解密；备份恢复后密钥行为；密钥失效提示。
- 数字判据：依赖解析与构建 0 冲突；密钥生成→加密→销毁进程→重启解密 3/3 成功；备份恢复后缺密钥时给出可读错误且不崩溃；主动删除 Keystore 条目模拟失效，应用检测到并提示。
- 备案路线：手工 Android Keystore AES-256-GCM。红线：**禁止 EncryptedSharedPreferences**。
- 允许路径：`spikes/s1-datastore-tink/**`、`docs/spikes/S-1-*.md`、`docs/adr/ADR-0001-*.md`、`gradle/libs.versions.toml`（仅依赖声明）、`docs/evidence/phase1/S-1-*.md`。
- 验收命令：fixture/JVM 单测；设备级 `connected` 阶段 `./gradlew :spikes:s1:connectedDebugAndroidTest`（设备/模拟器实测，WP-1 关门前补齐）；报告＋ADR 全字段。

### S-2 Konsist 兼容（现行 1.0.0-beta.1，0.5 天）

- 问题：跑通首版五条规则样例——引擎不 import 题材包；core 不依赖 feature；UI 不直连数据层；合规 actor 不可为空；题材包不写引擎名词。
- 数字判据：5/5 条规则合规样例通过、违规样例被拦截并报出预期规则，零漏拦。
- 备案路线：ArchUnit 或 grep 级 import 检查。
- 允许路径：`spikes/s2-konsist/**`、`tests/architecture/**`（保护路径，先申请）、`docs/spikes/S-2-*.md`、`docs/adr/ADR-0002-*.md`、`docs/evidence/phase1/S-2-*.md`。
- 验收命令：`bash ./verify --stage arch` 退出 0（规则样例的合规/违规对照测试全绿）。

### S-3 模型接口实测（自定义 API，0.5 天实践）

- 问题：用户可配置自定义 API（baseURL＋key＋模型名，OpenAI 兼容协议）；实测流式 SSE 格式、usage 回传字段有无与格式、取消语义、错误码分类、结构化输出支持；无 usage 时估算记账路径跑通样例；产出能力协商表。
- 数字判据：六类能力逐项有实测证据或明确标未测；fixture 回放测试全绿；无 usage 场景估算上限记账样例跑通；真实接口不可用 fixture 冒充；等待需求方配置的时间单列，不记通过。
- 允许路径：`spikes/s3-model-api/**`、`tests/fixtures/adapters/**`（保护路径，先申请）、`docs/spikes/S-3-*.md`、`docs/adr/ADR-0003-*.md`、`docs/capability-matrix.md`、`docs/evidence/phase1/S-3-*.md`。
- 验收命令：`./gradlew :spikes:s3:test` 退出 0；对真实接口脱敏实测记录；`bash ./verify --stage gitleaks` 无密钥入仓。
- 纪律：禁止按任何单一厂商私有行为写死；key 不进代码/仓库/日志/证据。

### S-4 tokens 生成器二选一（对比 0.5 天＋落地 0.5 天，第一周内拍板）

- 问题：默认 Kotlin/Gradle 自写生成器（只变换颜色/尺寸/圆角）对比 Style Dictionary（Node）的收益与代价；拍板写 ADR。
- 数字判据：生成结果连续两次字节一致；干净 worktree 重生成后 `git diff --exit-code -- theme tokens/generated` 为 0；手改生成文件或源变更未重生成时 `bash ./verify --stage tokens` 必红；`theme` 目录外硬编码色值/圆角字面量 grep 零命中；只做颜色/尺寸/圆角三类变换。
- 允许路径：`spikes/s4-tokens/**`、`tools/tokens-generator/**`、`tokens/**`（保护）、`theme/**`（保护）、`docs/spikes/S-4-*.md`、`docs/adr/ADR-0004-*.md`、`docs/evidence/phase1/S-4-*.md`。
- 验收命令：`./gradlew generateTokens` 后 `git diff --exit-code -- theme tokens/generated`；`bash ./verify --stage tokens`；篡改生成文件/改源未重生成的负向对照必红。
- 纪律：生成文件头 do-not-edit；生成器源与配置入保护路径。

---

## 5. WP-2 数据层（顺序锁死，先于流水线）

依据 DEVELOPMENT-GUIDE v3 §6.1：四类故事内容真相（书参数与模式、圣经字段级版本、账本含人物快照链/伏笔台账/时间线计划与实际双层、正文不可变版本链）；事实类（API 请求记录、用量流水、审计记录、执行状态）；派生（章/卷摘要带正文版本哈希与过期标记、FTS4 写时中文 unigram/bigram 预分词、书架进度、字数、审阅包、导出）。Room 为唯一存储，`exportSchema` 第一天开启，迁移测试入 verify。事实类不可当派生数据；禁止双写两处真相。

| 包 | 目标 | 允许路径（拟定） | 验收命令与通过判据 |
|---|---|---|---|
| WP-2.0 | Room 基座、schema 入仓、迁移测试骨架 | `core/model/**`、`core/data/**`、`core/data/schemas/**`、`gradle/libs.versions.toml` | `./gradlew :core:data:assembleDebug` 后 schema JSON 已跟踪；`bash ./verify` 退出 0；删一份 schema 迁移测试必红 |
| WP-2.1 | 故事真相四类：书参数与模式（总字数＋每章字数为篇幅主参数，卷/章派生，预算上限，题材包版本快照）、圣经字段级版本/锁定字段、账本（人物快照链、伏笔台账、时间线计划/实际双层）、正文不可变版本链＋`base_version_id` 乐观锁 | `core/model/**`、`core/data/**`、`core/data/schemas/**` | `./gradlew :core:data:testDebugUnitTest --tests "*Truth*"`；同 `base_version_id` 第二次提交被拒；版本不可变测试通过 |
| WP-2.2 | 事实类：API 请求记录（request ID＋任务指纹＋状态机字段＋原始响应落盘引用）、用量流水（token 分项、单价版本、金额、`estimated`）、审计只追加（actor 仅 user/system/user-waive，含模式切换与豁免） | `core/model/**`、`core/data/**` | 对应单测全绿；无删除/更新审计条目入口；actor 为空写入被拒 |
| WP-2.3 | 执行状态：任务队列落库＋启动对账、检查点、草稿节流落盘（约 2 秒或 500 字） | `core/data/**` | 队列对账测试通过；草稿节流测试通过；模拟崩溃遗留运行中任务进入预期状态 |
| WP-2.4 | 派生：章/卷摘要带正文版本哈希与过期标记（组装禁止静默使用过期摘要）；FTS4 中文 unigram/bigram 预分词；更新只走正文版本提交事务＋全量重建通道；派生可删可重建 | `core/data/**`、`core/data/schemas/**` | `./gradlew :core:data:testDebugUnitTest --tests "*Fts*" --tests "*Summary*"`；删光派生表重建后查询结果与重建前一致 |
| WP-2.5 | 伏笔状态机：`planned→planted→active→partially_resolved→resolved`，终止态 `abandoned`/`invalidated`；拆分合并生成新 ID 并留父子溯源；状态变更保存证据章节、正文版本与确认记录；回收必须有正文证据锚点（禁止字符偏移、禁止采信口头声称） | `core/model/**`、`core/data/**`、`tests/state-machine/**`（保护路径，先申请） | `./gradlew :core:data:testDebugUnitTest --tests "*Foreshadow*StateMachineTest"`；非法转移全部抛错；无证据锚点回收被拒；拆并后父子链可查 |
| WP-2.6 | 不变量与解耦测试：账本条目必有出处（章节版本＋原文引文锚定＋置信度）；伏笔拒绝非法转移；派生可删可重建；审计 actor 不可空；删光题材包，引擎能建一本无题材最小书 | `tests/invariants/**`、`tests/decoupling/**`、`core/data/**` | `./gradlew :core:data:testDebugUnitTest --tests "*Invariant*"`；`./gradlew :tests:decoupling:test --tests "*MinimalBookWithoutGenreTest"` 退出 0 |
| WP-2.7 | 备份恢复：SAF 导出整库一致性快照包（SQLite 一致性快照，不直接拷使用中库文件；schema 版本＋应用版本＋校验和＋完整性检查结果，不含 API key）；恢复走清单；恢复后按请求记录对账未完成调用；故障注入含备份/恢复中途杀进程与损坏包 | `core/backup/**`、`core/data/**`、`docs/evidence/phase1/WP-2-backup.md` | `./gradlew :core:backup:testDebugUnitTest`；包内无 key 字段；篡改校验和被拒；恢复后未完成调用进人工裁决不自动重跑；中途杀进程/损坏包用例通过 |

**WP-2 关门验收**：①无题材最小书测试绿；②迁移测试＋不变量测试全绿；③干净 worktree 连续两次 `bash ./verify` 退出 0、测试计数一致、归一化报告哈希一致；④证据落 `docs/evidence/phase1/WP-2.md`。

---

## 6. WP-3 流水线最小竖切（10 章端到端）

| 包 | 目标 | 允许路径（拟定） | 验收命令与通过判据 |
|---|---|---|---|
| WP-3.1 | 统一模型接入层：核心接口＋能力声明＋降级路径，按 S-3 能力表实现；SSE、取消、错误分类、usage/估算；key 只走 S-1 定案加密存储；OkHttp＋okhttp-sse 收到内容后不自动重连 | `core/model-api/**`、`core/security/**`、`gradle/libs.versions.toml` | fixture 回放单测全绿；切换 baseURL/模型名不改核心；无厂商私有字段写死 |
| WP-3.2 | 请求状态机：先落请求记录再发出；分块落盘；原始结果先持久化再审校结算；结果不确定不自动重跑、进人工裁决；取消保留部分文本为 AI 草稿不自动重跑 | `core/engine/request/**`、`tests/state-machine/**`（保护路径，先申请） | `./gradlew :core:engine:testDebugUnitTest --tests "*RequestStateMachineTest"`；非法转移与不确定态自动重跑用例按预期被拒；测试用例经监督方变异抽查 |
| WP-3.3 | 预算门：调用前检查、单请求最大输出 token、单章费用上限、单任务最大请求数、费用预留、80%/100% 闸门（100% 暂停队列并通知）、不自动降级；价格表可配置；无 usage 按估算上限记账标 `estimated` | `core/billing/**`、`config/pricing*.json`（示例，无真实账号） | `./gradlew :core:billing:testDebugUnitTest`；80% 提醒、100% 暂停队列、预留不足拒绝调用、estimated 记账用例通过 |
| WP-3.4 | 立项→圣经→总纲（结局锁定＋解锁协议）→卷纲/章纲（含伏笔 ID、出场人物表、章末钩子）；多候选发散→种子组合去重与距离筛选→选案，淘汰候选以结构化特征落盘为负样本、永不进生成上下文；双模式闸门（一键自动通过留 `actor=system`；模式只在卷边界切换并留痕；一键转连载须先补齐人工逐卷审阅记录） | `core/engine/planning/**`、`core/engine/storybible/**`、`core/engine/outline/**` | 对应阶段测试绿；一键模式审计 actor=system 可查；人工确认 actor=user 不可混写；结局解锁留痕；未经补审不许一键转连载 |
| WP-3.5 | 逐章回路：上下文组装可视化（约 6–10K token，溢出按优先级丢弃并记录、不许静默丢）→起草流式（草稿节流落盘）→确定性检查→模型审校（清单五类：时间线/人物/世界观/事实/风格）→修复≤3 轮→原子结算（正文版本与账本同事务；摘要/FTS 同事务标记过期异步重建）；硬伤默认停章不结算；隔离继续走物理隔离临时账本快照，下游标「下游待裁决」，导出带警告，`actor=user-waive`＋理由，裁决后临时快照作废（记录保留）、下游重新结算；软伤记录；无自动豁免 | `core/engine/chapterloop/**`、`core/engine/ledger/**`、`tests/state-machine/**`、`tests/pipeline/**` | `./gradlew :tests:pipeline:test`；修复第 4 轮被拒；硬伤停章不结算；隔离分支物理隔离且下游待裁决；无理由豁免被拒；过期审校/过期摘要不得结算/组装 |
| WP-3.6 | 最小 UI（V1 柔光玻璃版）：开书向导、创作控制台（九环节进度、当前章流式、暂停/取消、队列、用量/预算）、审阅包确认页；M3 组件/状态/无障碍；只做竖切必需，不做完整编辑器；色值/圆角只来自 tokens；金图仅监督方录制，执行方只跑 verify | `feature/onboarding/**`、`feature/console/**`、`feature/review/**`、`app/**` | `./gradlew :app:assembleDebug`；Compose UI 测试绿；`bash ./verify`（含 lint、tokens、监督方金图后的 screenshot 阶段）退出 0；整屏视觉以真机验收为准 |
| WP-3.7 | 审阅包与来源记录：第 10 章后（每卷末）产出审阅包（本卷摘要、伏笔三格、审校问题分级、人物状态变化、每章实际注入摘要、低置信条目）；含待裁决章时审阅包与导出带警告；正文版本级来源（人工原创/AI 生成/AI 改写/人工修改构成比例；供应商/模型/参数/prompt 版本/上下文版本/实际用量） | `core/reviewpack/**`、`core/engine/provenance/**` | `./gradlew :core:reviewpack:testDebugUnitTest`；来源字段齐全；待裁决警告存在；导出文件带 AI 标识（txt 首行/md frontmatter） |

**WP-3 四件套验收（缺一不可）**：

1. **真实计费实验**：需求方在本机未入仓配置填入自定义 API；真实跑完 10 章；保存全部请求记录：token 分项、费用、耗时分布（中位数/P90）、失败与重试记录；据此校准 v3 §10 三档成本模型并回写文档（仅成本模型段落）；证据脱敏。`docs/evidence/phase1/WP-3-billing.md`。
2. **断点恢复故障注入**：在请求发送、流式接收中、正文保存、账本结算四个点各强杀进程一次；重启后已接收内容不静默丢失、不确定请求不自动重跑、账本无半截结算。留测试记录 `docs/evidence/phase1/WP-3-fault-injection.md`。
3. **一致性对照**：人工构造案例集（人物死亡、改名、时间线变更、伏笔修改）跑回路，与人工标注影响范围对照，出漏检/误报清单 `docs/evidence/phase1/WP-3-consistency.md`。
4. **内容质量评审**：10 章成稿由监督方组织 AI 清单评审（人物/剧情推进/章末钩子/语言自然度/人物动机），需求方通读拍板；验收报告必须明写「质量门未过真人验证」；真人盲测推迟到首部中篇。`docs/evidence/phase1/WP-3-quality.md`。

- 允许路径：`core/engine/**`、`core/model-api/**`、`core/security/**`、`core/billing/**`、`core/reviewpack/**`、`feature/onboarding/**`、`feature/console/**`、`feature/review/**`、`app/**`、`tools/fault-injection/**`、`tools/bench/**`、`tests/pipeline/**`、`tests/state-machine/**`、`config/pricing*.json`、`docs/evidence/phase1/WP-3-*.md`、`docs/DEVELOPMENT-GUIDE.md`（仅 §10 成本模型校准回写）、`STATUS.md`、`TASKS.md`。
- 验收命令：`bash ./verify` 退出 0；四份证据文件齐全；监督方真机装跑记录（安装日志、关键屏截图、长任务后台存活）；`STATUS.md` 写入按已验证工作包重估的工期区间（第一里程碑，REVIEW-07）。
- 范围外：编辑器完整审稿面/多候选、导出定稿打磨（docx/GBK）、第二题材包、端侧 embedding、段落级来源切分、云同步、应用商店、一键直投平台。

---

## 7. WP-4 增量再结算 A/B 探针（固定 2 天时间盒，独立闸门）

- 顺序：WP-3 四件套验收通过 → STATUS 写入第一里程碑工期重估 → 执行 WP-4（REVIEW-07）。
- WP-4A 真值集：一页标注规则先行；20 章种子章、每章 3 类手改；标注原版／改动内容／真实受影响章集合／漏检与误报原因；标注工时计入 2 天。
- WP-4B 对照：A 增量抽取 vs B 整章重抽，各跑 3 次；人物死亡、关系变化、重大时间线变更等高风险变更默认整章或整段下游重算，不走增量。
- 判据（先写死）：增量被采用须同时满足 recall≥整章 95%、precision≥98%、成本≤整章 50%，否则默认整章重抽。结论写 ADR。
- 允许路径：`probes/incremental-ab/**`、`docs/probes/**`、`docs/adr/ADR-0005-*.md`、`docs/evidence/phase1/WP-4-*.md`、`STATUS.md`、`TASKS.md`。
- 验收命令：`bash ./verify` 退出 0；真值集与规则页经监督方确认；A/B 运行记录齐全；ADR 结论与判据一致；阶段一关门以 WP-4 ADR 落档为准。
