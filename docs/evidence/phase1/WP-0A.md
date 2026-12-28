# WP-0A 证据记录

- 日期：2026-12-28
- 分支：`agent/WP-0`（基于 `main` `4d70227`）
- 状态：已实施，待监督方验收

## 1. 权威文档原样入仓（REVIEW-01）

一次性提交：`4976171 docs(WP-0A): add governing documents baseline`（仅四个 docs 文件）。

来源目录：`C:\Users\shouj\.dsh\mobile-inbox\session-3f82341c-cc78-46b4-8e1b-ba35d8885037\`

| 来件 | 入仓路径 | SHA-256（来件＝入仓，逐字节一致） | 入仓 blob（`git hash-object`，等于来件 no-filters 哈希） |
|---|---|---|---|
| `开发指引 v3.md` | `docs/DEVELOPMENT-GUIDE.md` | `a66dd38ab674fee3c79b569841db0ede5832e9ccc4f8e82a729e1d7dc4d2911b` | `d919ceedfcc5f10a8d87692b0854bac6caf58c7c` |
| `依赖定案.md` | `docs/DEPENDENCY-FINAL.md` | `3ed0c35e5d7c2506f9f01548c0b891558458def0de7b940cf9a9519162799e63` | 见 git 提交 |
| `执行保障定案.md` | `docs/EXECUTION-SAFEGUARDS-FINAL.md` | `1e1819d8cfa192de3e67e88390182338836835299f6121c0ecbbe5529ec4161e` | 见 git 提交 |
| `风险登记.md` | `docs/RISK-REGISTER.md` | `9ed6418d502100bd2e5c435ded6b7a914e1708e6e5581040a6f0d65b53d1e67e` | 见 git 提交 |

验证方式：`Get-FileHash -Algorithm SHA256` 对比来件与入仓文件；`git hash-object docs/DEVELOPMENT-GUIDE.md` 与 `git hash-object --no-filters <来件>` 均为 `d919ceed…`；`git ls-files --eol` 显示四个文件 `i/lf w/lf`。文档内容未作任何改动。

## 2. 落仓文件清单（WP-0A）

| 文件 | 作用 | SHA-256（提交前快照） |
|---|---|---|
| `AGENTS.md` | 永久规则（保护路径，REVIEW-11 追认中） | `6f8f9f2cd0535ca923b689b095c15b2ea70cd08c299252bdacf0c72baa60de08` |
| `docs/PROTECTED-PATHS.md` | 保护路径清单与修改流程 | `79c94756c881a1b3604db9968b44c66fdc5f4eb7a5a2c10a473dbceb68a08346` |
| `docs/REVIEW.md` | REVIEW-00 裁定登记、全文复核结论、REVIEW-11、确认原文存档 | `6c2a32d9009a5d7e577289044d0fa9496ea0d6d0059d7bca67f992badac85084` |
| `docs/ORIGINS.md` | 出处登记表 | `46e759acad0d3fb7b2542a7b54a602717f9ec7efd67620ddb2ae19e913988057` |
| `TASKS.md` | 工作包清单、冻结判据与 verify 接口 | 见 git（本文件提交后为基线） |
| `STATUS.md` | 基线、工作包状态、工具链事实、下一步 | 见 git |
| `.gitignore`、`.gitattributes`、`README.md` | 忽略与密钥排除、行尾规则、入口说明 | 见 git |

> 说明：`TASKS.md`、`STATUS.md` 会在后续每包完成时正常更新，不列入静态哈希对照；保护路径文件的最终哈希以监督方在仓库外留存的为准。

## 3. 验收命令与结果（待监督方重跑）

```powershell
cd D:\DSHWork\ai-writing-app
@('AGENTS.md','STATUS.md','TASKS.md','docs/PROTECTED-PATHS.md','docs/REVIEW.md','docs/ORIGINS.md') | ForEach-Object { "$_ => $(Test-Path $_)" }
git ls-files -- 'AGENTS.md' 'STATUS.md' 'TASKS.md' 'docs/PROTECTED-PATHS.md' 'docs/REVIEW.md' 'docs/ORIGINS.md' 'docs/DEVELOPMENT-GUIDE.md' 'docs/DEPENDENCY-FINAL.md' 'docs/EXECUTION-SAFEGUARDS-FINAL.md' 'docs/RISK-REGISTER.md'
git log --format='%s' -n 20 -- agent/WP-0
```

执行方本地预期结果：六项 `True`；十份文件均被版本控制；WP-0A 提交均匹配 `^(docs|chore)\(WP-0A\): `。

## 4. 工具链事实（REVIEW-04 起）

- 探测不到系统 JDK/Gradle/gitleaks；Android SDK 在 `C:\Users\shouj\AppData\Local\Android\Sdk`。
- 已安装固定版本 Eclipse Temurin JDK `17.0.21.1+2` 至 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（用户目录，非仓库），`java -version` 输出 `openjdk version "17.0.21.1" 2026-11-17`。
- Gradle 与 gitleaks 的固定版本在 WP-1.0／WP-0B 记录；安装包均不入仓库。
