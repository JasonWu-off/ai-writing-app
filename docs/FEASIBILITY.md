# FEASIBILITY —— 可行性调研

> 阶段 0 交付物 1/4。核实日期：**2026-12-27**（Asia/Shanghai）。
> 证据规则：`【已核实】`＝本次直接读取的官方公开文档；`【分析】`＝基于已核实事实的工程判断，不是事实；`【未核实】`＝没有查到公开数据或本次无法验证，不编造。来源清单见 [research/sources.md](../research/sources.md)。
> 本次未注册任何账号、未产生任何付费调用、未写产品代码。

## 0. 结论摘要

| 议题 | 结论 | 依据强度 |
|---|---|---|
| 技术路线 | 原生 Kotlin + Jetpack Compose，不换 Flutter | 【分析】 |
| 编辑器路线 | **MVP 纯文本优先**：以 Markdown 源文当纯文本编辑（不做所见即所得），自研基于 Compose state-based `BasicTextField`（`TextFieldState`）的编辑页 | 【分析】+ 官方文档存在性【已核实】 |
| 富文本 | MVP 不做；后续候选 Compose Rich Editor（Apache-2.0），Sora Editor 不适合散文写作且为 LGPL | 【已核实】其定位/许可证 |
| 阶段 1 先接的 AI 接口 | **DeepSeek 官方 API**，模型 `deepseek-flash`，关闭思考模式 | 【已核实】接口能力与价格 |
| 流式客户端 | OkHttp + `okhttp-sse`（或 Ktor Client SSE 插件，二选一，推荐 OkHttp） | 【已核实】Ktor 能力；OkHttp【未核实-本次】 |
| 中断与保留 | 取消/断线时已生成文本保留为「AI 草稿」，不自动并入正文；替换类动作在用户点「采纳」前原文不动 | 【分析】 |
| 存储 | Room（SQLite）为唯一事实源：文档表 + 版本快照表；导出走文件 | 【分析】 |
| 导出 | txt、md 直接可行；docx 用自研最小 OOXML 生成器可行但需阶段 1 验证兼容性 | 【分析】 |
| 最大不确定性 | 5 万字级在 Compose `BasicTextField` 上的滚动/输入/流式追加性能——**未核实**，阶段 1 第一件事做实测 spike | 【未核实】 |

---

## 1. 技术路线：Kotlin + Jetpack Compose（默认候选）

### 1.1 结论

维持任务书默认候选：**原生 Kotlin + Jetpack Compose**，不主张换 Flutter。

### 1.2 理由

1. **设计规范就是 Compose 实现**：Atlas 规范要求映射到 Compose Material 3（ColorScheme / Typography / Shapes）、玻璃模糊用 Android `RenderEffect`（API 31+）并按系统版本降级、悬浮 Dock 用自定义布局与弹簧动画。这些都需要直接触达 Android 视图与图形 API，原生实现路径最短。
2. **无跨端层**：首发只做 Android；Flutter 会引入 Dart 运行时与平台通道，`RenderEffect` 模糊、`navigationBars` inset、IME 与文本输入法行为都要经平台通道或第三方插件，排障面更大。
3. **文本输入能力**：Compose 的 state-based `TextFieldState` 提供文本、选区与编辑缓冲的原生模型，便于做选区动作与流式草稿（官方文档页存在【已核实】；具体 API 细节在阶段 1 以所锁定的 Compose 版本为准）。
4. **与本机已有基线一致**：工作区既有 Android Agent 基线即 Kotlin + Compose，工具链（JDK 17 / Android SDK / Gradle）已在本机就绪，无新增环境成本。

### 1.3 如改走 Flutter 的代价（仅作对比，不主张）

| 维度 | 原生 Compose | Flutter |
|---|---|---|
| 设计 token 落地 | M3 主题对象直接映射 | 需自建 ThemeExtension 重写全套 token |
| 玻璃模糊与降级 | `RenderEffect` + `Build.VERSION.SDK_INT` 判定 | 需 BackdropFilter/插件，降级判定仍需写平台代码 |
| 文本输入与 IME | 系统 `BasicTextField` 输入栈 | 自绘文本输入，中文输入法候选/长文选区问题历史上更常见【未核实-本次】 |
| 产物体积 | 无额外运行时 | 增加 Flutter 引擎体积【未核实-具体数值】 |
| 团队/本机环境 | 已有 | 需新装 SDK（本机是否已有 Flutter 未核实） |

**结论**：没有证据支持换路线。保持 Compose。

---

## 2. AI 接口路线比较

### 2.1 三家/三条路线总表（核实日期 2026-12-27）

| 维度 | DeepSeek 官方 API | 火山方舟（Volcengine Ark） | 用户自备 OpenAI 兼容接口 |
|---|---|---|---|
| 接入形态 | `https://api.deepseek.com`，OpenAI 格式；另有 Anthropic 格式与 Responses API【已核实】 | 方舟托管模型推理服务，Chat Completions API；官方文档列有「兼容 OpenAI SDK」【已核实-页面存在】 | 用户自填 Base URL + Key；协议按 OpenAI Chat Completions |
| 代表模型 | `deepseek-flash`（DeepSeek-V4.1-Flash-1214）、`deepseek-v4-pro`（DeepSeek-V4-Pro-0813）【已核实】 | 豆包系（Doubao-Seed-2.2-turbo、Doubao-Seed-2.1-pro/lite 等）；方舟也提供 DeepSeek-V4.1-Flash 页面【已核实-目录】 | 取决于用户自建网关与其上游 |
| 上下文长度 | **1M**（两模型均同）【已核实】 | 【未核实】模型列表页为动态渲染，本次未取到正文；价格页按输入长度分档（见下） | 取决于网关与上游模型【未核实】 |
| 最大输出 | 384K（`max_tokens` 1–384K；未设时非思考默认 8K、思考默认 64K）【已核实】 | 【未核实】 | 【未核实】 |
| 价格（元 / 百万 tokens） | `deepseek-flash`：缓存命中输入 0.02（空闲）/0.04（高峰）；未命中输入 1/2；输出 4/8。`deepseek-v4-pro`：命中 0.15/0.30；未命中 4.5/9.0；输出 13.5/27.0。高峰＝北京时间周一至周五（不含法定节假日）9:00–12:00、14:00–18:00；其余为空闲【已核实】 | 在线推理常规：Doubao-Seed-2.2-turbo 输入 3.00、缓存命中 0.15、输出 15.00（输入长度档 [0,1024]）；Doubao-Seed-2.1-pro 6.00/1.20/30.00；Doubao-Seed-2.1-lite 0.80/0.16/2.70；Doubao-Seed-2.0-lite 输入 0.60 起（分档）【已核实-价格页读取到的部分；更低行被截断未核实】 | 由用户与上游/网关结算；App 侧零成本 |
| 流式输出 | `stream: true` → SSE，增量在 `choices[].delta`，以 `data: [DONE]` 结束；`stream_options.include_usage` 可让最后一块带 `usage`；等待期间发 `: keep-alive` 注释；10 分钟未开始推理服务器关连接【已核实】 | Chat Completions API 页面存在，是否 SSE/字段名/结束标记【未核实】 | 取决于网关；标准 OpenAI Chat Completions 支持 `stream` SSE【分析，本次未读正文】 |
| 接入限制 | 按账号并发：`deepseek-flash` 2500、`deepseek-v4-pro` 500；超限 HTTP 429；按账号计与 Key 无关【已核实】 | 需注册火山引擎账号、开通方舟、创建 API Key；是否强制实名、限流数值【未核实】 | 取决于用户网关配置 |
| 特色能力 | 思考模式默认开启（可关）；对话前缀续写 Beta（`/beta`）；FIM 补全 Beta；上下文硬盘缓存默认开启；JSON Output；Tool Calls【已核实】 | 深度思考、上下文缓存、续写模式 Prefill Response、批量推理等（目录可见）【已核实-存在】 | 取决于网关 |
| 错误码 | 400/401/402/408/413/422/429/500/503/504 均有官方释义【已核实】 | 官方有错误码页【已核实-存在】 | 取决于网关 |

### 2.2 「流式实现与中断语义」专列（按用户 2026-12-27 修正新增）

#### 2.2.1 三家流式实现与中断语义

| 项 | DeepSeek 官方 | 火山方舟 | 自备 OpenAI 兼容 |
|---|---|---|---|
| 传输 | HTTP + SSE（`text/event-stream`），`stream: true`【已核实】 | 【未核实】 | 标准为 SSE【分析】 |
| 结束信号 | `data: [DONE]`；最后内容块带 `usage` 且 `finish_reason` 非空【已核实】 | 【未核实】 | 取决于网关 |
| 结束原因 | `finish_reason`：`stop` / `length` / `content_filter` / `tool_calls` / `insufficient_system_resource` / `aborted`【已核实】 | 【未核实】 | 取决于网关 |
| 保活/超时 | 流式期间持续发 `: keep-alive` 注释；10 分钟未开始推理即关闭连接【已核实】 | 【未核实】 | 取决于网关 |
| 客户端主动取消 | 关闭连接/取消协程即可停止接收【分析】；取消后服务端是否停止计费、是否保留已生成内容【未核实】 | 【未核实】 | 取决于网关 |
| 思考模式对写作的影响 | 默认开启；开启时 `temperature`/`top_p` 等失效或受限；思维链走 `reasoning_content` 与 `content` 分离；不携带 `tools` 时无需回传【已核实】 | 【未核实】 | 取决于网关 |
| 对写作场景的建议 | 写作动作（续写/润色/改写等）**关闭思考模式**（`thinking: {type: "disabled"}` 或 `reasoning_effort: "none"`），降低首字延迟与输出 token 成本；若保留思考模式，只展示 `content`，`reasoning_content` 单独折叠或丢弃【分析】 | — | — |

#### 2.2.2 安卓端 SSE 客户端选型

| 候选 | 事实 | 评价 |
|---|---|---|
| **OkHttp + `okhttp-sse`**（推荐） | OkHttp 是 Android 生态事实标准的 HTTP 客户端，官方提供 `okhttp-sse` 构件与 `EventSources`/`EventSourceListener` 接收 SSE；取消即 `EventSource.cancel()` 或取消调用【未核实-本次未重新打开官方页面，基于公开构件认知】 | 体积小、可控、超时与拦截器成熟；与 kotlinx.serialization 手写解析 `data:` 行完全可控，最适合我们这种只需读 OpenAI 风格 SSE 的场景 |
| Ktor Client + SSE 插件 | 官方文档：SSE 插件只需 `ktor-client-core`；`install(SSE)` 后可配置 `maxReconnectionAttempts`/`reconnectionTime` 自动重连、`showCommentEvents()`、`bufferPolicy`（保留已处理事件供失败时诊断）；`ClientSSESession` 在会话块结束或连接关闭时作用域自动取消【已核实】 | 若阶段 1 已决定用 Ktor 做全部网络层则选它；其自动重连对「生成中途断线」并不适用（见下），需要关闭或不用 |
| 裸 `HttpURLConnection` | 可行但需手写线程、超时、取消 | 不推荐 |

**推荐**：OkHttp + `okhttp-sse`。理由：写作 App 网络面很小（一个 POST 流式接口 + 可选模型列表），OkHttp 的取消语义直接（cancel → 读循环抛 `IOException`），不需要 Ktor 全家桶。若阶段 1 引入 Ktor 做其他网络功能，可改用 Ktor SSE 插件，结论不变。

#### 2.2.3 取消生成后已生成文本的保留策略

核心原则：**人主笔，AI 产出在用户明确采纳前不进入正文；已生成的部分永不静默丢弃。**

1. **流式期间**：增量只写入独立的「草稿缓冲」（内存 + 可选的临时草稿落盘），不直接改写正文 `Document.content`。
2. **追加类动作（续写）**：生成中在光标后以草稿态预览；用户点「停止」→ 已接收的文本转为「AI 草稿」候选，提供「插入」「丢弃」「重试」三选一；不自动插入。
3. **替换类动作（润色/扩写/改写/缩写）**：原文保持不动，草稿区展示结果；「采纳」才替换选区并生成版本快照；「停止」→ 已生成部分留作草稿可查看，原文不变；「丢弃」清空草稿。
4. **结构化动作（起名/大纲）**：结果写入草稿或新文档，不直接改正文。
5. **取消时刻的记录**：草稿元数据记录 `finishReason = user_cancelled | network_error | length | stop`，便于版本历史与用户理解。

#### 2.2.4 断线时的状态处理

| 状态 | 判定 | 处理 |
|---|---|---|
| 正常完成 | 收到 `finish_reason = stop` 且 `data: [DONE]` | 草稿定稿，等用户采纳；记录 usage |
| 服务端截断 | `finish_reason = length` 或 `insufficient_system_resource` / `content_filter` | 保留已生成文本为草稿，提示「已到长度上限/被截断」，可继续生成或重试 |
| 网络中断 | 读流抛 `IOException`/超时，未收到 `[DONE]` | **不自动重连**（重连会重复生成、重复计费、无法与已有片段对齐）；已收文本转草稿 + 提示重试 |
| 用户取消 | 用户点停止，主动 cancel 调用 | 同上，草稿保留，状态标 `user_cancelled` |
| 请求未被接受 | 429/5xx/连接失败且**尚未收到任何内容** | 可有限重试：最多 1–2 次，指数退避（如 1s、3s）；401/402/400/422 不重试，直接给出可读错误（401 提示检查密钥，402 提示余额不足）【分析】 |
| 长时间无响应 | 连接建立但无增量 | 连接/读超时（如 30–60s 无任何字节）判定失败；`keep-alive` 注释视为有字节，用于刷新读超时【分析】 |

**SSE 解析注意**（来自 DeepSeek 官方文档【已核实】）：需忽略空行与以 `:` 开头的注释行；`data:` 行可能跨多行；只处理 `choices[].delta.content`，忽略 `reasoning_content`；`usage` 只在最后一块出现（或按 `include_usage` 每块出现但仅末块非空）。

---

## 3. 编辑器方案

### 3.1 路线裁决：纯文本优先 vs 富文本

**裁决：MVP 走「纯文本优先」——以 Markdown 源文作为纯文本编辑，不做所见即所得富文本。**

| 维度 | 纯文本 / Markdown 源文 | 富文本（span / HTML 模型） |
|---|---|---|
| AI 动作适配 | 选区即纯字符串切片；续写/扩写/润色/改写/缩写/起名/大纲的输入输出都是纯文本，直接替换或追加即可 | 需处理 span 边界、跨段选区、格式继承；AI 返回的 Markdown/纯文本要再转 span |
| 流式追加 | 往缓冲区末尾追加字符串；提交时在光标处 `insert` 一段纯文本，简单 | 增量需带格式解析与 span 合并，流式过程中格式未闭合易抖动 |
| 版本历史与回退 | 快照或 diff 都是纯文本，天然可存可回退 | 需序列化富文本结构（HTML/JSON），diff 与回退复杂 |
| 撤销栈 | 系统输入撤销 + 应用层版本；AI 替换作为一次原子编辑 | 库需自带含格式的撤销栈（Compose Rich Editor 声称支持） |
| 存储与导出 | 正文即 .md/.txt，导出零转换；docx 可后做 | 需存 HTML/JSON，再转 md/txt/docx |
| 手机端用户预期 | 网文/文案作者多数接受 Markdown 符号或纯文本；所见即所得需阶段 1 验证 | 对普通用户更友好，但实现风险高 |
| 实现成本与风险 | 低；核心风险只在长文性能（见 3.3） | 高；依赖第三方库的成熟度与性能数据缺失 |

**依据说明**：写作 App 的核心价值在「大纲 → 起草 → 选区 AI 动作 → 版本回退」，这些动作在纯文本模型上全部可闭环；富文本是排版体验的加分项，不是 MVP 闭环的必要条件。MVP 可用 Markdown 语法，但编辑器把它当纯文本（等宽/系统字体可后续调），预览渲染放后续。

**富文本的后续路线**：若用户验收后要求所见即所得，候选 Compose Rich Editor（见 3.2）。

### 3.2 Compose 下的编辑器选型

| 方案 | 事实 | 适配度评估 |
|---|---|---|
| **自研：state-based `BasicTextField` + `TextFieldState`（推荐 MVP）** | Compose 官方文本输入文档与 `TextFieldState` API 参考页存在【已核实】；state-based API 以 `TextFieldState` 持有文本与选区，编辑通过 `edit { }` 缓冲完成【分析，阶段 1 以锁定版本核对具体 API】 | 纯文本天然契合；选区文本可读；程序化插入/替换可控；无第三方许可证与维护风险。代价：撤销栈、长文性能、选区菜单需自己打磨 |
| Compose Rich Editor（MohamedRejeb） | Apache-2.0；README 标注 1.3.0（Kotlin 2.4.20 / Compose 1.12.1，Android API 23+）；`RichTextState` 持有文档，基于 state-based `BasicTextField`；支持标题/列表/加粗/链接/图片/代码块；HTML 与 Markdown 导入导出、JSON 无损存储；撤销重做含格式变化；Markdown 快捷输入【已核实-README】 | 功能最贴合「富文本」需求、许可证友好。风险：长文性能与流式追加行为无公开数据【未核实】；1.3.0 对较新 Kotlin/Compose 版本有要求，需与阶段 1 锁定的版本对齐【已核实-README 版本表】 |
| Sora Editor（Rosemoe） | LGPL-2.1；定位「Android 代码编辑器库」；基于自定义 View（`AndroidView` 嵌入 Compose）；增量语法高亮、自动补全、撤销/重做、搜索替换、自动换行、TextMate/TreeSitter【已核实-README】 | 面向代码编辑，不是散文写作；LGPL-2.1 对闭源分发有合规义务（动态链接/可替换性要求需法务确认）【分析】；嵌入 Compose 需 `AndroidView` 互操作。**不推荐**用于写作正文 |

**结论**：MVP 自研纯文本编辑页；富文本作为后续，首选 Compose Rich Editor，Sora Editor 排除。

### 3.3 重点核实项（5 万字级）

> 阶段 0 不写代码，无法实测；以下逐项给出「已知事实 / 未核实 / 阶段 1 验证方法」。

| 核实项 | 现状 | 阶段 1 验证方法 |
|---|---|---|
| 5 万字滚动性能 | **未核实**。没有公开的 Compose `BasicTextField` 5 万字滚动帧率数据；`BasicTextField` 单文本布局在超长文本下的测量/绘制开销是主要疑虑【分析】 | 做 spike：载入 5 万字中文（含 500 段），测滚动 jank 帧率、首帧耗时、内存；若不合格，备选：按章/按段拆分为多个编辑块 + `LazyColumn`，或正文用只读渲染 + 局部编辑 |
| 5 万字输入性能 | **未核实** | 同上 spike，测连续输入 100 字/分钟的帧耗时与输入延迟（Perfetto / Macrobenchmark） |
| 选区操作 | `TextFieldState.selection` 可读选区；系统文本工具栏/自定义悬浮菜单需验证【分析】 | spike 验证长按选词、拖拽手柄、跨段选区、自定义「AI 动作」悬浮菜单；确认选中文本与光标位置 |
| 流式追加不卡顿 | **未核实**。工程做法：增量先入独立 `StringBuilder`，以约 30–60ms 节流批量刷新草稿 UI；草稿与正文分离，完成才一次性写入正文；避免每 token 触发整页重组【分析】 | spike 用真实 DeepSeek 流式（或本地回放 SSE）测掉帧与内存；对比「每 token 重组」与「节流 + 独立草稿」 |
| 撤销栈 | Compose 输入自带 IME 级撤销行为；程序化 AI 替换是否进入系统撤销栈、state-based API 是否暴露 undo/redo 能力，**未核实**（未读到 API 正文） | 阶段 1 以锁定版本实测；无论结果如何，应用层版本历史（快照）独立于系统撤销栈，保证 AI 替换可回退 |
| 版本历史对编辑器的侵入 | 无 | 应用层在 AI 动作前后、手动保存、定时/退后台时生成快照 |

**结论**：编辑器是全项目最大技术不确定性。阶段 1 第一周先做性能 spike（1–2 人日），通过后再铺开编辑页。

---

## 4. 本地存储

### 4.1 方案对比

| 方案 | 说明 | 评价 |
|---|---|---|
| **Room（SQLite）为事实源（推荐）** | `Document` 表存正文 TEXT 与元数据；`Version` 表存版本快照；`Folder` 表存文件夹；事务保证一致性；`Flow` 驱动 UI【分析】 | 一致性、迁移、查询都有官方支持；Room 文档存在【已核实】。正文 5 万字 = 约 150 KB UTF-8，SQLite TEXT 无压力【分析】 |
| 文件（.md）+ 索引 | 正文落盘为文件，元数据存 Room/JSON 索引 | 便于用户直接取用与备份；但正文与索引双写一致性、原子改名、搜索需自行维护；导出本来就要写文件，可后续加「镜像备份」而不作为事实源 |

**结论**：Room 为事实源；导出/备份写文件（Storage Access Framework 或系统分享）。

### 4.2 数据模型（概念，阶段 1 细化）

- `Folder(id, name, parentId?, sortOrder, createdAt)`
- `Document(id, folderId?, title, content, createdAt, updatedAt, charCount, deletedAt?)`
- `Version(id, documentId, content, createdAt, source: manual | ai_action | pre_restore | autosave, actionType?, label?)`
- 后续可选：`DocumentFts`（全文索引）。

### 4.3 数据量级估算

假设：中文为主，UTF-8 约 3 字节/字；UTF-16 内存约 2 字节/字。

| 对象 | 体量 |
|---|---|
| 单篇 5 万字正文（UTF-8） | 约 150 KB（磁盘） |
| 单篇 5 万字正文（内存） | 约 100 KB（不算对象开销） |
| 单篇 5 万字 × 50 个全量版本 | 约 7.5 MB |
| 20 篇 × 5 万字 × 30 个版本 | 约 450 MB（全量快照上限，未压缩） |
| 典型：50 篇 × 平均 1 万字 × 20 个版本 | 约 30 MB |
| 版本策略 | MVP 全量快照简单可靠；每篇设版本上限（如 50 个，超出合并最旧）+ 手动/自动快照触发规则；后续可改「段落级去重/差异存储」压缩到远小于上表【分析】 |

**结论**：量级完全在手机本地数据库能力内；需要的是版本保留策略而非压缩算法。

### 4.4 搜索

- MVP：`LIKE '%关键词%'` 扫标题与正文，本地几十篇文档规模可接受【分析】。
- 后续：Room 支持 FTS；中文分词是难点（默认分词器对中文不友好），需选型验证【未核实】。阶段 0 不选型。

### 4.5 导出

| 格式 | 结论 | 依据 |
|---|---|---|
| txt | MVP 直接可行：正文原样写文件 | 【分析】 |
| md | MVP 直接可行：正文即 Markdown 源文 | 【分析】 |
| docx | **后续**。docx 是 ZIP 包内的 OOXML（`word/document.xml`、`styles.xml`、`[Content_Types].xml`、`_rels`）；可用 `java.util.zip` 自研最小生成器（段落/标题/加粗），零依赖、体积小；Apache POI 等 Java 库在 Android 上的体积与方法数代价大、兼容性未验证【未核实】 | 【分析】 |

导出交互：系统分享面板 / Storage Access Framework 让用户选保存位置；不申请广泛存储权限。

---

## 5. 风险清单

| # | 风险 | 触发条件 | 影响 | 规避办法 | 状态 |
|---|---|---|---|---|---|
| R1 | 5 万字长文在 Compose 单 `BasicTextField` 下卡顿 | 载入/滚动/输入 5 万字级文档 | 核心体验不达标 | 阶段 1 首周性能 spike；不达标则改分块编辑/`LazyColumn` 分段渲染；再不行评估 Compose Rich Editor 或降级为分段文档模型 | 未核实 |
| R2 | 流式追加引发频繁重组掉帧 | 每收到一个 delta 就更新正文状态 | 输入卡顿、发热 | 草稿缓冲与正文分离；节流批量刷新（约 30–60ms）；只在完成时提交正文 | 分析 |
| R3 | 断线后自动重连导致重复文本/重复计费 | 网络抖动、SSE 半途断开 | 文本错乱、费用增加 | 已收到内容后不自动重连；转草稿 + 用户手动重试；仅对未收到内容的失败做有限退避重试 | 分析 |
| R4 | 取消后服务端仍计费 | 用户中途取消 | 少量费用 | 官方未说明取消后计费语义【未核实】；产品上告知「取消只停止接收」；用量以 usage 为准 | 未核实 |
| R5 | 思考模式默认开启导致首字慢、费用高 | 未显式关闭思考模式 | 写作体验差 | 写作动作统一传 `thinking: {type:"disabled"}` 或 `reasoning_effort:"none"`；若保留则只展示 `content` | 已核实（默认开启） |
| R6 | 密钥泄露 | 密钥写入代码/日志/备份/剪贴板 | 账号被盗刷 | 仅存 App 私有存储（EncryptedSharedPreferences 或 Keystore 加密）；不写日志、不入库、不回显完整密钥；设置页只显示掩码 | 分析 |
| R7 | API 价格/模型名变动 | 官方调价或下线旧模型名 | 成本变化、调用失败 | 模型名与 Base URL 做成设置项；启动时可用 `/models` 校验；价格以官方页面为准，不在代码写死 | 已核实（文档声明价格可变） |
| R8 | 供应商限流 429 / 5xx | 高峰期或异常重试 | 生成失败 | 指数退避、有限重试、可读错误提示；MVP 单请求串行 | 已核实（429 语义） |
| R9 | 上下文与费用膨胀 | 每次把整篇长文 + 大量上下文发给模型 | 单次请求费用升高、延迟增大 | 续写只带光标前文（可截取最近 N 字）+ 可选大纲/指令；润色类只带选区与必要前后文；展示每次用量 | 分析 |
| R10 | docx 兼容性差 | 自研最小 OOXML 生成器输出不规范 | Word/WPS 打不开或丢格式 | MVP 只做 txt/md；docx 后续做并在 Word/WPS/Google Docs 上人工验证；复杂格式再评估库 | 分析 |
| R11 | 本地数据丢失 | 卸载、换机、误删、数据库损坏 | 稿件丢失 | 自动保存 + 版本快照 + 一键导出备份；明确不做云同步的前提下提示用户自行备份 | 分析 |
| R12 | 玻璃模糊在 Android 12 及以下闪退 | 在 API ≤32 启用实时模糊 | 崩溃 | 任务书给定实测结论：仅浮动层用玻璃；Android 13+（API 33+）启用，≤32 自动降级实色面；阶段 1 在真机/模拟器按版本回归 | 已给定实测结论 |
| R13 | 第三方编辑器库维护/许可证风险 | 采用 Compose Rich Editor 或 Sora | 升级受阻、合规义务 | MVP 不依赖；后续采用前核对版本矩阵与许可证（Apache-2.0 可用，LGPL-2.1 需评估） | 已核实许可证 |
| R14 | 上架合规成本 | 若选择上架应用商店 | 工期与资质不确定 | 首发建议自用/侧载，避开账号、支付、备案、生成式 AI 合规等；若上架另行调研【未核实】 | 未核实 |
| R15 | 长文首次载入与内存峰值 | 打开 5 万字文档并重建文本布局 | 卡顿/内存峰值 | 阶段 1 spike 一并测；正文加载放 IO 线程，编辑器状态在主线程一次赋值 | 分析 |

---

## 6. 未核实项汇总（本文件范围）

1. 火山方舟：流式参数细节与结束标记、模型上下文长度、限流数值、实名/开通的具体要求、完整价格表（页面被截断部分）。
2. OpenAI：定价、上下文长度（本次未读取模型页）。
3. 自建网关（one-api / new-api 等）：未查阅任何网关文档，兼容性与限制均未核实。
4. DeepSeek 取消后服务端计费语义。
5. Compose `BasicTextField`/`TextFieldState` 在 5 万字级文档的滚动、输入、选区、流式追加、撤销栈表现；具体 API 细节（`undo/redo` 是否暴露）以阶段 1 锁定版本实测为准。
6. Compose Rich Editor 的长文性能、流式追加行为、与阶段 1 锁定 Compose/Kotlin 版本的兼容性。
7. Apache POI 等库在 Android 上生成 docx 的可行性（仅列为备选，未验证）。
8. Room FTS 对中文分词的效果。
9. 上架合规清单。
10. OkHttp SSE 官方页面本次未重新读取（404/构件认知）。

## 7. 阶段 1 推荐

1. 技术路线：Kotlin + Jetpack Compose；最小依赖集（Compose BOM、Room、OkHttp + okhttp-sse、kotlinx.serialization、DataStore/EncryptedSharedPreferences）。
2. AI 接口：**先只接 DeepSeek 官方 API**，`deepseek-flash`，关闭思考模式；Base URL、模型名、密钥放设置页；接口层按 OpenAI 兼容格式设计，第二阶段再加「自定义 Base URL」即可复用。
3. 编辑器：纯文本 Markdown 源文 + 自研 state-based `BasicTextField`；第一周完成 5 万字性能 spike 再定稿。
4. 存储：Room 事实源 + 版本快照上限策略；导出 txt/md 走 SAF/分享；docx 放后续。
