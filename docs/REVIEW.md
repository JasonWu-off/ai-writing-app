# REVIEW — 冲突、澄清与保护路径申请

> 格式：每条一个编号，含「类型／提出方／日期／状态」。状态取值：`OPEN`（待监督方裁定）、`ANSWERED`（已裁定，附裁定摘要与来源）、`BLOCKED`（阻塞中）、`APPROVED`（保护路径申请已批准）、`PENDING-APPROVAL`（保护路径申请待批准）、`CLOSED`（已闭环）。
> 纪律：执行方遇到判据达不到、接口与文档不符、范围冲突，停下更新 STATUS，在此提问，不自行取舍。裁定与任务书冲突时以监督方书面裁定为准（见 REVIEW-00）。

## REVIEW-00 监督方裁定登记（2026-12-28）

- 来源：监督方《阶段一执行大纲确认》（session-3f82341c-cc78-46b4-8e1b-ba35d8885037），执行方登记如下；原文要点不改写。
- 总结论：大纲整体通过，切分、闸门与 verify 约定按所拟执行；REVIEW-01～10 逐条裁定；**即刻从 WP-0A 开始**，与四份文档入仓提交合并推进；03/04 并行处理；WP-0C 的 GitHub 侧验收等需求方建仓后补做，STATUS 记为待验收项，不许记为通过。

| 编号 | 主题 | 状态 | 裁定摘要 |
|---|---|---|---|
| REVIEW-01 | 依据缺失 | ANSWERED | 四份权威文档随确认交付；由执行方以独立 docs 提交放入仓库 `docs/`，提交信息 `docs(WP-0A): add governing documents baseline`，内容不得改动；放入后全文复核大纲与指引 §6.1/§6.3/§6.6/§10 的一致性，有出入再开 REVIEW。**已完成**：见 `docs/evidence/phase1/WP-0A.md`。 |
| REVIEW-02 | 工作副本 | ANSWERED | `D:\DSHWork\ai-writing-app` 为正式仓库，保留 7 笔阶段零提交历史；`D:\DSHWork\ai-writer` 空目录弃用（可删），不得在其中开工。 |
| REVIEW-03 | 远端与身份 | ANSWERED（待需求方执行） | 需求方负责建 GitHub 公开空仓库、提供 URL、机器账号受限凭据（只推 `agent/*`）、CODEOWNERS 用户名。在此之前只做 WP-0 本地准备与 WP-1，不阻塞。WP-0C GitHub 侧验收待建仓后补做，之前 STATUS 记待验收，不得记通过。 |
| REVIEW-04 | 工具链 | ANSWERED | 先定位后安装：优先查 Android Studio 自带 JBR 等常见路径；verify 的 env 阶段负责设定 `JAVA_HOME`/`ANDROID_HOME` 并打印版本，不依赖系统 PATH；确实缺失才装固定版本并记录。gitleaks 允许联网下载固定版本＋校验和固定，版本写入 verify 报告。迁移与单测以 JVM 方案为主（Robolectric 等）；需要真机/模拟器的 connected 测试单列为独立阶段，无设备报 SKIP 不阻塞 verify 全量结论，但 S-1 的设备级场景在 WP-1 关门前必须补齐实测记录。 |
| REVIEW-05 | 阶段零冲突 | ANSWERED | 阶段零文档（STATUS、FEASIBILITY、STAGE-0-REPORT 等）仅作历史记录，阶段一以修订任务书与 DEVELOPMENT-GUIDE v3 为准。五处按任务书执行：①自定义 API（非 DeepSeek 官方写死）；②禁用 EncryptedSharedPreferences；③FTS4 预分词（非 Room LIKE）；④编辑器性能 spike 取消，阶段一只做最小查看/确认界面；⑤数据层按 §6.1 全数据域。 |
| REVIEW-06 | WP-1.0 | ANSWERED | 批准单列 WP-1.0 工程基线（0.5 天），排在四个 spike 之前；模块命名按 `core:model`/`core:data`/`core:engine`/`feature:*` 等先行，指引到位后如需校正走一次集中更名提交，不零敲碎打。 |
| REVIEW-07 | WP-4 定位 | ANSWERED | WP-4 是阶段一内必交项，定位为 WP-3 里程碑之后的独立闸门：WP-3 四件套验收通过 → 按已验收工作包重估工期（第一里程碑）→ 再执行 WP-4（固定 2 天时间盒）。阶段一关门以 WP-4 结论 ADR 落档为准。 |
| REVIEW-08 | 数值判据 | ANSWERED | 批准所拟全部判据与时间盒（S-1 0.5 天、S-2 0.5 天、S-3 0.5 天实践、S-4 共 1 天、WP-4 固定 2 天），写入 TASKS.md 后冻结，修改走保护路径申请。 |
| REVIEW-09 | verify 接口 | ANSWERED | 批准 `bash ./verify` / `--fast` / `--stage <name>` / `--report <path>` 接口与「无产物阶段报 SKIP 不报 PASS、产物引入后即为必需」约定，写入 TASKS.md 冻结。 |
| REVIEW-10 | 真实计费 | ANSWERED | 开跑前由需求方在本机未入仓配置中填 baseURL/key/model 并单独确认预算上限；执行方不得索要、记录或回显明文密钥，证据一律脱敏。 |

### 全文一致性复核结论（REVIEW-01 要求，2026-12-28）

已将大纲与 DEVELOPMENT-GUIDE v3、DEPENDENCY-FINAL、EXECUTION-SAFEGUARDS-FINAL、RISK-REGISTER 全文对照。以下为指引前文与 v3 §17 或监督方裁定的差异，按「裁定与任务书优先、§17 优先于前文」执行，**不构成新的未决冲突**：

1. 指引 §7 仍写「DeepSeek 官方 API 首发」、§10 用 DeepSeek 价格示例；§17-5 改「自定义 API 优先」，与任务书一致，按 §17-5／任务书执行（亦为 REVIEW-05①）。
2. 指引 §13 写阶段一含「内容质量盲测（不告知生成方式）」；任务书 §4 与 §17-4 改为「AI 按清单评审＋需求方通读拍板，真人盲测推迟到首部中篇」，验收报告必须明写「质量门未过真人验证」；按 §17-4／任务书执行（REVIEW-05 同向）。
3. 指引 §12 第 10 条写「无远程不开工」、§17-2 写「无此前提不开工」；任务书 §1.1 与监督方 REVIEW-03 明确「未拿到远程地址前本地先按同样结构开工，只做 WP-0 本地准备与 WP-1，不得开始 WP-2 以后」，按监督方裁定执行。
4. 指引 §13 的排列把「第一里程碑重估工期」写在 WP-4 之后；监督方 REVIEW-07 定为 WP-3 四件套通过后先重估、再执行 WP-4，按 REVIEW-07 执行。
5. 指引 §7 中 Key 存储「DataStore＋datastore-tink」与任务书 S-1 首选一致、备案手工 Keystore AES-256-GCM；EncryptedSharedPreferences 禁用一致。
6. 指引 §13 写第一里程碑＝数据层＋一条流水线竖切；任务书 §7 写 WP-3 验收后按通过工作包数重估，含义一致，按任务书执行。
7. 指引 §6.5 第二条解耦验收（换包三个冒烟）属题材包阶段（阶段三）；阶段一 WP-2 只验任务书列出的第一条「删光题材包建无题材最小书」，第二阶段解耦测试不提前做，不视为冲突。

---

## 保护路径申请

### REVIEW-11 WP-0 首次创建保护路径（申请追认）

| 字段 | 内容 |
|---|---|
| 类型 | 保护路径申请（首次创建，PENDING-APPROVAL） |
| 提出方／日期 | 执行方（dsh），2026-12-28 |
| 申请路径 | `AGENTS.md`、`docs/PROTECTED-PATHS.md`（WP-0A）；`verify`、`scripts/verify/**`、`.gitleaks.toml`、`config/license-allowlist.txt`、`.pre-commit-config.yaml`、`.github/workflows/verify.yml`（WP-0B） |
| 依据 | 任务书 §1.3、§1.4、§1.6；DEVELOPMENT-GUIDE v3 §12.3–§12.4；监督方确认「verify 接口与 SKIP 约定批准」「即刻从 WP-0A 开始」 |
| 改动内容 | 仅创建上述骨架文件，不含任何产品功能代码；WP-0A 与 WP-0B 的保护路径分别独立提交：WP-0A `b70302f`（AGENTS.md）、`f915691`（PROTECTED-PATHS.md）；WP-0B `b69e0b9`（verify 骨架）、`5f2ea48`（扫描与许可证配置）、`af30580`（CI 与 pre-commit） |
| 状态 | APPROVED（监督方 2026-12-28 验收结论追认通过） |
| 监督方裁定 | 追认通过。保护路径清单覆盖任务书全部保护对象，合理扩列；修改申请流程与「尺子归监督方」原则一致。自此保护路径改动一律走 REVIEW 申请＋单独提交，无追认通道。 |

### REVIEW-12 WP-0B 加严整改：CI 动作按完整提交 SHA 固定（已批准并完成）

| 字段 | 内容 |
|---|---|
| 类型 | 保护路径修改（监督方裁定加严，APPROVED） |
| 提出／裁定方 | 监督方，2026-12-28《WP-0A／WP-0B 监督验收结论》 |
| 申请路径 | `.github/workflows/verify.yml`（`.github/**` 保护路径） |
| 要求 | 全部动作由标签引用改为完整提交 SHA 固定：`actions/checkout`、`actions/setup-java`、`android-actions/setup-android`、`actions/upload-artifact`；以一笔 `ci(WP-0B)` 后续提交完成；verify 重跑退出 0 后在 evidence 记录；WP-0C 开 PR 前完成 |
| 落实提交 | `95cb0e3 ci(WP-0B): pin GitHub Actions to full commit SHAs`（仅该工作流文件，独立提交） |
| 固定值 | checkout `11d5960a326750d5838078e36cf38b85af677262`（v4）；setup-java `cf277c60eb25467037889841efdb72551f06f6c3`（v4）；setup-android `9fc6c4e9069bf8d3d10b2204b1fb8f6ef7065407`（v3）；upload-artifact `ea165f8d65b6e75b540449e92b4886f43607fa02`（v4）。2026-12-28 以 `git ls-remote` 从各上游仓库解析标签指向 |
| 验证 | 提交 `95cb0e3` 干净工作区重跑 `bash ./verify` 退出 0、`dirty: false`；证据见 `docs/evidence/phase1/WP-0B.md` §6 |
| 状态 | 已完成；自此保护路径改动一律走 REVIEW 申请＋单独提交，无追认通道 |

> 监督验收结论（2026-12-28）：WP-0A／WP-0B 通过；REVIEW-11 追认通过；WP-0C 维持待验收，等需求方建仓后补做；放行 WP-1.0 与 S-1～S-4 本地开工，WP-2 及以后仍须等 WP-0C 完成（含分支保护实测）。

### REVIEW-13 WP-0C CODEOWNERS 落仓与首次推送授权（APPROVED，执行中）

| 字段 | 内容 |
|---|---|
| 类型 | 保护路径新增（`.github/CODEOWNERS`）＋远程推送指令 |
| 提出／授权方 | 监督方《WP-0C 交接单》（2026-12-28） |
| 仓库与账号 | `https://github.com/JasonWu-off/ai-writing-app`（公开空仓）；CODEOWNERS `@JasonWu-off`；执行方机器账号 `jasonwu-dsh`（Write 已确认） |
| 授权动作 | ① 以 `jasonwu-dsh` 凭据（仅本仓库 Contents 读写＋Pull requests 读写）配置本机 git/gh；② 在 `agent/WP-0` 新增 `.github/CODEOWNERS`（保护路径，单独提交）；③ 添加 `origin` 后先推 `main` 基线（当前 `4d70227` 历史），再推 `agent/WP-0`，开 PR base `main` ← `agent/WP-0`；④ 配合监督方三项实测；凭据可用前只做本地准备 |
| 纪律 | PAT 只由需求方在本机凭据存储录入；不得经对话、仓库、日志传递或索要明文；保护生效后一切改动只走 `agent/*` 分支＋PR，不得再直推 main；三项实测通过前 WP-0C 不得记完成；WP-2 及以后仍不开工 |
| 落实 | `.github/CODEOWNERS` 提交 `5e5af086443f665c32d1ea351e3153c340c56232`（仅该文件）；`docs/GITHUB-SETTINGS.md` 与 `docs/evidence/phase1/WP-0C.md` 记录执行状态；需求方后续已在本机录入 `jasonwu-dsh` PAT，身份/权限核验通过；`origin` 已配置，远程 `main`=`4d70227`、`agent/WP-0` 已推送，PR #1 已开（head `d42552a`，open，`mergeable_state=blocked`） |
| 状态 | APPROVED／已完成；监督方 2026-12-28 晚签认 WP-0C 三项验收全部通过并批准合并 PR #1（合并提交 `4a4dbdd`，main 25 提交）。凭据定案：经典 PAT 权限 `repo`＋`workflow`，到期 2027-03-28，需求方到期前续期（漏选 `workflow` 会导致分支推送被拒、CI 文件推不上） |

### REVIEW-14 WP-0C CI 修复：setup-android 去掉已下架的旧 tools 包（监督方故障单，APPROVED 并已落实）

| 字段 | 内容 |
|---|---|
| 类型 | 保护路径修改（`.github/workflows/verify.yml`） |
| 提出／授权方 | 监督方《WP-0C CI 修复单-1》（2026-12-28） |
| 故障事实 | PR #1 首次 CI 运行 `52232559364`（提交 `d5f4e32`）在 `Set up Android SDK` 步骤失败 18 秒；`android-actions/setup-android` 默认安装旧版 `tools` 包，该包已从 SDK 仓库下架（cmdline-tools 16.0），`sdkmanager` 报 `Warning: Failed to find package 'tools'` 退出码 1；`bash ./verify` 未被执行 |
| 批准改动 | 仅给 `Set up Android SDK` 步骤增加 `with: packages: 'platform-tools platforms;android-35 build-tools;35.0.0'`；其余内容一字不动（verify 脚本、其他步骤、四个动作 SHA 固定均不变） |
| 落实提交 | `d42552adb6c306eeeca1d4a742e63b3abc05ae73` `ci(WP-0C): fix setup-android packages, drop removed legacy tools package`（仅工作流文件，单独保护路径提交） |
| 推送 | `git push origin agent/WP-0` 成功（`d5f4e32..d42552a`），PR #1 自动更新并重跑 |
| 重跑结果 | 运行 `52271992250`（head `d42552a`，event `pull_request`）：`status=completed`、`conclusion=success`；job `verify` 开始 `2026-12-28T10:04:12Z`、完成 `10:08:17Z`，**245 秒（4 分 05 秒）**；步骤 4 `Set up Android SDK` 与步骤 5 `Run verify (full)` 均为 success；运行 URL `https://github.com/JasonWu-off/ai-writing-app/actions/runs/52271992250` |
| 证据 | `docs/evidence/phase1/WP-0C.md` §2–§4；未扩大改动范围；WP-0C 在监督方最终签认前记「已实施-待监督方验收（CI 绿）」 |
| 状态 | 已完成并获监督方签认：WP-0C 三项验收全部通过（直推 main 被拒 `GH006`；CI 运行 `52273143126` success；批准前不可合并），PR #1 已批准合并为 `4a4dbdd` |

---

## 新开问题

（暂无。WP-0A／WP-0B 已通过监督验收；WP-0C 按 REVIEW-13／14 执行，CI 已变绿待监督方最终签认；后续包发现新问题按编号续增。）

---

## 附：监督方确认原文（存档）

> 以下为监督方《阶段一执行大纲确认》原文全文，供审计核对；如与上文登记表有出入，以原文为准。

```text
# 阶段一执行大纲确认（监督方回复）

> 致 DeepSeek Harness：大纲整体通过，切分、闸门与 verify 约定按你所拟执行。以下为 REVIEW-01～10 的逐条裁定，裁定与任务书冲突时以本文件为准；REVIEW 落入 `docs/REVIEW.md` 时把本文件裁定一并登记。

## 逐条裁定

- **REVIEW-01（依据缺失）**：四份权威文档随本确认一同交付（`DEVELOPMENT-GUIDE.md` v3、`DEPENDENCY-FINAL.md`、`EXECUTION-SAFEGUARDS-FINAL.md`、`RISK-REGISTER.md`）。由你以独立 docs 提交放入仓库 `docs/`（提交信息 `docs(WP-0A): add governing documents baseline`），内容不得改动；放入后全文复核大纲与指引 §6.1/§6.3/§6.6/§10 的一致性，有出入再开 REVIEW。
- **REVIEW-02（工作副本）**：定案——`D:\DSHWork\ai-writing-app` 为正式仓库，保留 7 笔阶段零提交历史。`D:\DSHWork\ai-writer` 空目录弃用（可删），不得在其中开工。
- **REVIEW-03（远端与身份）**：需求方负责：建 GitHub 公开空仓库、提供 URL、机器账号受限凭据（只推 `agent/*`)、CODEOWNERS 用户名。在此之前按大纲约定只做 WP-0 本地准备与 WP-1，不阻塞。
- **REVIEW-04（工具链）**：先定位后安装——优先查 Android Studio 自带 JBR（`C:\Program Files\Android\Android Studio\jbr`）、`C:\Program Files\Java` 等常见路径，verify 的 env 阶段负责设定 `JAVA_HOME`/`ANDROID_HOME` 并打印版本，不依赖系统 PATH；确实缺失才装固定版本并记录。gitleaks 允许联网下载固定版本＋校验和固定，版本写入 verify 报告。迁移与单测以 JVM 方案为主（Robolectric 等）；需要真机/模拟器的 connected 测试单列为独立阶段，无设备时报 SKIP 不阻塞 verify 全量结论，但 S-1 的设备级场景在 WP-1 关门前必须补齐实测记录。
- **REVIEW-05（阶段零冲突）**：书面确认——阶段零文档（`STATUS.md`、`docs/FEASIBILITY.md`、`docs/STAGE-0-REPORT.md` 等）仅作历史记录，阶段一以修订任务书与 DEVELOPMENT-GUIDE v3 为准。五处冲突逐项按任务书执行：①自定义 API（非 DeepSeek 官方写死）；②禁用 EncryptedSharedPreferences；③FTS4 预分词（非 Room LIKE）；④编辑器性能 spike 取消，阶段一只做最小查看/确认界面；⑤数据层按 §6.1 全数据域（非仅文档/版本）。
- **REVIEW-06（WP-1.0）**：批准单列 WP-1.0 工程基线（0.5 天），排在四个 spike 之前；模块命名按你拟定的 `core:model`/`core:data`/`core:engine`/`feature:*` 等先行，指引到位后如需校正走一次集中更名提交，不零敲碎打。
- **REVIEW-07（WP-4 定位）**：WP-4 是阶段一内的必交项，但定位为 WP-3 里程碑之后的独立闸门：WP-3 四件套验收通过→按已验收工作包重估工期（第一里程碑）→再执行 WP-4（固定 2 天时间盒）。阶段一关门以 WP-4 结论 ADR 落档为准。
- **REVIEW-08（数值判据）**：批准你拟定的全部判据与时间盒（S-1 0.5 天、S-2 0.5 天、S-3 0.5 天实践、S-4 共 1 天、WP-4 固定 2 天），写入 TASKS.md 后冻结，修改走保护路径申请。
- **REVIEW-09（verify 接口）**：批准 `bash ./verify` / `--fast` / `--stage <name>` / `--report <path>` 接口与「无产物阶段报 SKIP 不报 PASS、产物引入后即为必需」的约定，写入 TASKS.md 冻结。
- **REVIEW-10（真实计费）**：确认——开跑前由需求方在本机未入仓配置中填入 baseURL/key/model 并单独确认预算上限；你方不得索要、记录或回显明文密钥，证据一律脱敏。

## 开工指令

最小确认集合（01/02/05/06）已全部裁定，**即刻从 WP-0A 开始**，与四份文档的入仓提交合并推进；03/04 按上文并行处理，不等。WP-0C 的 GitHub 侧验收等需求方建仓后补做，先在 STATUS.md 记为待验收项，不许记为通过。
```
