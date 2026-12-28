# AGENTS.md — 永久规则

本文件适用于 `D:\DSHWork\ai-writing-app` 仓库内的全部工作，阶段一及后续阶段有效。本文件是保护路径：执行方不得在功能提交中修改；确需修改时按 `docs/PROTECTED-PATHS.md` 的申请流程单独提交并经监督方批准。

## 1. 每个会话开工前

1. 读 [STATUS.md](STATUS.md)：当前阶段、最后已验证基线 commit、下一步、阻塞项。STATUS 与 git 不一致时以 git 为准。
2. 读 [TASKS.md](TASKS.md)：工作包清单、允许路径、范围外、验收命令、状态。
3. 读 [docs/REVIEW.md](docs/REVIEW.md)：监督方裁定与未决问题；有阻塞性未决项不得自行取舍。
4. 读 [docs/PROTECTED-PATHS.md](docs/PROTECTED-PATHS.md)：确认本包会不会触碰保护路径。
5. `git status`、`git branch --show-current`、`git log --oneline -5`：不继承对话记忆里的旧快照，按当前 git 事实工作。

## 2. 权威次序与冲突处理

权威依据优先级：

1. 阶段一任务书（修订版）及监督方的书面裁定（登记在 `docs/REVIEW.md`；裁定与任务书冲突时以裁定为准）。
2. [docs/DEVELOPMENT-GUIDE.md](docs/DEVELOPMENT-GUIDE.md)（v3，§17「最终方向定案」优先于前文冲突口径）。
3. [docs/DEPENDENCY-FINAL.md](docs/DEPENDENCY-FINAL.md)。
4. [docs/EXECUTION-SAFEGUARDS-FINAL.md](docs/EXECUTION-SAFEGUARDS-FINAL.md)。
5. [docs/RISK-REGISTER.md](docs/RISK-REGISTER.md)。

阶段零文档（`docs/PRD.md`、`docs/FEASIBILITY.md`、`docs/DESIGN-MAPPING.md`、`docs/STAGE-0-REPORT.md` 及其在 STATUS 中的旧记录）只作历史记录；阶段一以修订任务书与 v3 指引为准。

遇到判据达不到、接口与文档不符、范围冲突：停下，更新 STATUS 为阻塞，在 `docs/REVIEW.md` 提问，不扩范围、不换路线、不自行取舍。四份权威文档内容不得修改；确需勘误只能由监督方处理。

## 3. 身份、分支、提交

- 正式仓库：`D:\DSHWork\ai-writing-app`；`D:\DSHWork\ai-writer` 已弃用，不在其中开工。
- 执行方只在 `agent/<工作包ID>` 分支提交（阶段一用 `agent/WP-0` 起）；`main` 只由监督方经 PR 批准合并。禁止直推 main（远程配置后为服务器强制）。
- 推送使用机器账号/受限令牌；提交身份用仓库本地配置 `DSHWork Agent <agent@dshwork.local>`，不改全局身份，不冒用需求方身份。
- 提交信息：Conventional Commits 且带工作包 ID，例如 `docs(WP-0A): add governing documents baseline`。一事一提交；保护路径单独提交。
- 每包中途强制中间提交；每包完成即更新 `STATUS.md`、`TASKS.md` 并提交，不攒到会话结束。
- STATUS 只记事实：最后已验证基线 commit、已验证事实、待验收项、下一步。自报「完成」不等于验收通过；验收以监督方重跑 verify＋真机装跑为准。
- 不重写已推送历史；不在共享分支强推。

## 4. 保护路径

见 [docs/PROTECTED-PATHS.md](docs/PROTECTED-PATHS.md)。修改保护路径必须先在 `docs/REVIEW.md` 申请、单独提交、经监督方批准；混入功能提交直接退回。执行方只能提议新增架构规则，规则归监督方维护。金图只许监督方录制/更新，执行方只能校验。

## 5. 范围纪律（阶段一范围外，做了算违规）

- 编辑器完整审稿面与多候选、第二个及以后题材包、结构修订增强版、端侧 embedding、段落级来源切分（阶段一只到正文版本级）、导出定稿打磨（docx/GBK）、一键直投平台、云同步、应用商店事宜。
- 任何计划外「顺手优化」、计划外模块、提前实现后续阶段功能。
- 阶段一 UI 只做竖切必需：开书向导、创作控制台、审阅包确认页的最小查看/确认界面。
- 每个工作包验收时核对 diff 是否含计划外模块；含了回退该包。

## 6. 零复制与许可证

- 只借开源项目的设计思想与结构，禁止复制代码片段（已知参考项目含 GPL/AGPL）。每个借用的思想登记到 [docs/ORIGINS.md](docs/ORIGINS.md)：借了什么、没抄什么、落地位置。
- 新增依赖须可解释用途与许可证；Licensee 扫描与 allowlist 归监督方。SBOM 为验收补充材料。
- 不在代码、注释、fixture 中夹带来源不明的大段文本。

## 7. 密钥与隐私纪律（公开仓库标准）

- API key 只由用户在 App 内填写，只存 WP-1 S-1 定案的加密存储；禁止进入代码、仓库、日志、备份、提交信息、对话、测试证据。
- 不索要、不记录、不回显明文密钥。需要真实接口配置时由需求方写入本机未入仓配置；证据一律脱敏。
- `.env`、`local.properties`、`secrets.properties`、签名文件、本地 API 配置、`out/`、`.tools/` 等已被 `.gitignore` 排除；不得用 `git add -f` 绕过。
- gitleaks 进 verify 全量（含历史）与 pre-commit 快速子集；扫描配置受保护。发现疑似密钥：停止提交，按 REVIEW 上报，不把密钥粘进 REVIEW。
- 日志只记事件，禁止正文、prompt 全文、响应正文、密钥进入日志与崩溃报告。
- 真实用户正文与真实测试数据永不入仓；测试只用虚构样本，且不含任何真实个人信息。

## 8. 验证纪律

- 单入口 `verify`：编译＋单测＋lint＋tokens 漂移＋截图校验＋架构测试＋Licensee 许可证扫描＋gitleaks 全量。只检查不自动修复，退出码即结论；报告带基线 commit 与环境指纹（JDK/AGP/Kotlin/Gradle/gitleaks 等）。
- 接口（已冻结，见 TASKS.md）：`bash ./verify`、`bash ./verify --fast`、`bash ./verify --stage <name>`、`bash ./verify --report <path>`。
- 尚无产物的阶段报 `SKIP` 不报 `PASS`；产物一经引入该阶段即为必需。`--fast` 只作提交前反馈，不作门禁。
- 自动脚本全绿只代表代码验收层通过；系统验收、真机验收、产品验收缺一层不算阶段完成。
- 未实测项不写成已核实；报告区分【已核实】【分析】【未核实】及证据路径。

## 9. 数据与流水线硬条款（阶段一）

- Room 为唯一存储；`exportSchema` 第一天开启；迁移测试入 verify。四类真相：书参数与模式、圣经、账本、正文不可变版本链。事实类只能追加或按状态机推进；派生数据可删可重建，禁止双写真相。
- 正文修改只有一个提交入口，带 `base_version_id` 乐观锁；审校结果绑定所审正文版本，过期结果不得结算。
- 请求状态机：先落请求记录再发出 → 已发送未确认 → 流式接收中（响应分块落盘）→ 响应完整（原始结果先持久化再审校结算）／失败／结果不确定。结果不确定不自动重跑，进人工裁决；取消保留草稿不自动重跑。
- 硬伤默认停章不结算；隔离继续必须使用物理隔离的临时账本快照、下游标「下游待裁决」、导出带警告、记 `actor=user-waive`＋理由；不存在自动豁免。软伤 3 轮修复后可带病通过并留记录。
- 预算门：调用前检查、单请求输出上限、单章费用上限、单任务最大请求数、费用预留、80% 提醒、100% 暂停队列并通知；不自动降级模型；无 usage 时按估算上限记账并标 `estimated`。
- 模型接入为用户可配置的自定义 API（baseURL＋key＋模型名，OpenAI 兼容协议）；统一核心接口＋能力声明＋降级路径，禁止写死任何厂商私有行为。
- 生成来源记录到正文版本级（供应商/模型/参数/prompt 版本/上下文版本/实际用量与来源构成）。
- 审计 actor 仅 `user`/`system`/`user-waive`，不可为空、不可混写；审计与用量记录只追加。
- 伏笔状态机按 v3 §6.6：`planned→planted→active→partially_resolved→resolved`，终止态 `abandoned`/`invalidated`；拆分合并生成新 ID 留父子溯源；回收必须有正文证据锚点。

## 10. spike 与范围锁

- 每项 spike 按模板落一页报告＋ADR：问题／拍板人／时间盒／数字判据／备案路线／证据／决策／复议条件。时间盒与判据见 TASKS.md，已冻结，修改走保护路径申请。
- 未通过或未完成的 spike，其依赖功能不得进入计划；不得用 fixture 结果冒充真实接口实测。
- 范围锁＝TASKS.md 路径清单＋diff 门禁＋豁免记录入仓；功能开关不作范围锁。

## 11. 「完成」的定义

- 代码与文档已提交到 `agent/*` 分支；本包更新了 STATUS/TASKS；verify 对应阶段通过；证据落 `docs/evidence/phase1/`；报告不含自身提交哈希。
- 最终以监督方在干净 worktree 重跑 verify、审阅 diff、必要时真机装跑为准。阶段一验收记录必须明写「质量门未过真人验证」。

## 协作方式（自动化，2026-12-28 起）
- 开工先读：open 状态的 GitHub Issues（任务来源）＋自己已开 PR 上的 review 评论（监督方结论），以仓库状态为准，不等口头转达。
- 每个工作包对应一个 Issue；提交与 PR 描述中引用 Issue 编号。
- 推送后无需喊话：监督方巡查会自动接手复核；结论只看 PR review（批准/请求修改）。
- 触及 `docs/AUTOMATION.md`「必须停下」清单的改动，不要先做——在 Issue 里说明并等需求方决定。
