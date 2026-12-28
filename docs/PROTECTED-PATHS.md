# 保护路径清单（PROTECTED-PATHS）

> 依据：阶段一任务书 §1.4；DEVELOPMENT-GUIDE v3 §12.4；EXECUTION-SAFEGUARDS-FINAL 第 3 条。
> 尺子归监督方：下列路径由监督方维护并在仓库外留存哈希。执行方修改前必须在 `docs/REVIEW.md` 申请，批准后**单独提交**（该提交只含保护路径改动，不混功能代码），并在提交信息带工作包 ID。混入功能提交直接退回。

## 1. 清单

| # | 路径／模式 | 内容 | 引入包 | 当前状态 |
|---|---|---|---|---|
| 1 | `verify` | 单入口验收脚本 | WP-0B | 已引入（首次创建，见 REVIEW-11） |
| 2 | `scripts/verify/**` | verify 的实现、固定版本与校验和、扫描规则辅助 | WP-0B | 已引入（首次创建，见 REVIEW-11） |
| 3 | `.gitleaks.toml` | 密钥扫描配置（含自定义规则、测试 fixture 例外） | WP-0B | 已引入（首次创建，见 REVIEW-11） |
| 4 | `.github/**` | CI 工作流、CODEOWNERS、PR/分支保护相关配置 | WP-0B／WP-0C | 部分引入：CI 工作流于 WP-0B；CODEOWNERS 待 WP-0C |
| 5 | `config/license-allowlist.txt` | Licensee 许可证 allowlist 与策略说明 | WP-0B | 已引入（首次创建，见 REVIEW-11） |
| 6 | `.pre-commit-config.yaml`、`.githooks/**` | pre-commit 快速子集（只作反馈，不作门禁） | WP-0B | 已引入 `.pre-commit-config.yaml`（见 REVIEW-11） |
| 7 | `tokens/**` | tokens 唯一数值源与生成配置（S-4 定案后细化路径） | WP-1 S-4 | 计划中 |
| 8 | `theme/**` | tokens 生成物，文件头 do-not-edit，禁止手改 | WP-1 S-4 | 计划中 |
| 9 | `goldens/**` | 组件级截图金图目录；只许监督方在干净 worktree 录制/更新，执行方只能校验 | WP-3 | 计划中 |
| 10 | `tests/architecture/**` | 架构测试与 Konsist 规则（五条规则以内） | WP-1 S-2 | 计划中 |
| 11 | `tests/fixtures/adapters/**` | 模型适配器 fixture（SSE、usage、错误码、取消语义回放样本） | WP-1 S-3 | 计划中 |
| 12 | `AGENTS.md` | 永久规则 | WP-0A | 已引入（见 REVIEW-11） |
| 13 | `tests/state-machine/**` | 请求状态机、硬伤/隔离继续、伏笔状态机等状态机测试用例（含变异抽查基准） | WP-2／WP-3 | 计划中 |
| 14 | `docs/PROTECTED-PATHS.md` | 本清单自身 | WP-0A | 已引入（见 REVIEW-11） |
| 15 | `docs/DEVELOPMENT-GUIDE.md`、`docs/DEPENDENCY-FINAL.md`、`docs/EXECUTION-SAFEGUARDS-FINAL.md`、`docs/RISK-REGISTER.md` | 权威依据基线；内容不得改动（REVIEW-01） | WP-0A | 已入仓，SHA-256 见 `docs/evidence/phase1/WP-0A.md` |

> 说明：第 12–15 项是在任务书列出的保护对象之外，由执行方按监督方「尺子不归被监督者」原则提议并先行登记；第 14 项是本清单自身，修改清单本身也需要批准。第 7、10、11、13 项的最终路径在对应工作包落地时随首次提交登记；**任何落在保护目录内的新增/修改都按保护路径处理**，不因上表尚未细化而豁免。

## 2. 修改申请流程

1. 在 `docs/REVIEW.md` 新增条目：编号、申请路径、改动理由、改动摘要、影响评估、是否涉及权威文档口径。
2. 等待监督方在该条目下书面批准（状态改为「已批准」）。
3. 单独建提交：只包含被批准的保护路径文件；提交信息形如 `<type>(WP-xx): <protected path change>`，正文引用 REVIEW 编号。
4. 在 `docs/evidence/phase1/` 记录该提交哈希与批准条目。监督方在仓库外更新哈希。
5. 未获批准、未单独提交或混入功能改动：整包退回，相关功能改动一并回退。

## 3. 监督方仓库外留哈希（参考命令）

```bash
git ls-files -- 'verify' 'scripts/verify/**' '.gitleaks.toml' '.github/**' 'config/license-allowlist.txt' '.pre-commit-config.yaml' 'tokens/**' 'theme/**' 'goldens/**' 'tests/architecture/**' 'tests/fixtures/adapters/**' 'AGENTS.md' 'tests/state-machine/**' 'docs/PROTECTED-PATHS.md' | sort | xargs -r sha256sum
```

执行方每次触碰保护路径都必须在 `docs/REVIEW.md` 有对应批准条目；否则视为违规改动。
