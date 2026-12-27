# 阶段 0 调研来源清单

核实日期：2026-12-27（Asia/Shanghai）。全部为公开可访问页面，未登录、未注册账号、未产生付费调用。

## 已直接抓取并读取正文的官方来源

| 主题 | URL | 读取结果 |
|---|---|---|
| DeepSeek 模型与价格 | https://api-docs.deepseek.com/zh-cn/quick_start/pricing/ | 已读全文（模型、上下文、输出长度、价格、时段、并发） |
| DeepSeek Chat Completions API | https://api-docs.deepseek.com/zh-cn/api/create-chat-completion/ | 已读全文（stream、SSE、`[DONE]`、stream_options、finish_reason、参数） |
| DeepSeek 限速与隔离 | https://api-docs.deepseek.com/zh-cn/quick_start/rate_limit/ | 已读全文（并发、user_id、keep-alive、10 分钟关闭） |
| DeepSeek 错误码 | https://api-docs.deepseek.com/zh-cn/quick_start/error_codes/ | 已读全文 |
| DeepSeek 思考模式 | https://api-docs.deepseek.com/zh-cn/guides/thinking_mode/ | 已读全文（默认开启、reasoning_content、参数失效） |
| DeepSeek 上下文硬盘缓存 | https://api-docs.deepseek.com/zh-cn/guides/kv_cache/ | 已读全文（默认开启、命中规则、usage 字段） |
| DeepSeek 对话前缀续写（Beta） | https://api-docs.deepseek.com/zh-cn/guides/chat_prefix_completion/ | 已读全文（`/beta` base URL、prefix 参数） |
| 火山方舟文档首页 | https://www.volcengine.com/docs/82379 | 已读（目录、产品定位） |
| 火山方舟模型价格 | https://www.volcengine.com/docs/82379/1544106?lang=zh | 部分读取：正文在 Doubao-Seed-2.0-lite 处被截断，已取得多款模型单价 |
| 火山方舟 Chat Completions API | https://www.volcengine.com/docs/82379/1494384?lang=zh | 未取得正文（动态渲染，仅返回导航） |
| OpenAI Chat API 参考 | https://platform.openai.com/docs/api-reference/chat | 重定向到 developers.openai.com，页面存在，正文未逐项读取 |
| Ktor Client SSE 文档 | https://ktor.io/docs/client-server-sent-events.html | 已读全文（SSE 插件、重连配置、bufferPolicy） |
| Compose Rich Editor README | https://raw.githubusercontent.com/MohamedRejeb/Compose-Rich-Editor/main/README.md | 已读全文（Apache-2.0、1.3.0、功能） |
| Sora Editor README | https://raw.githubusercontent.com/Rosemoe/sora-editor/main/README.md | 已读全文（LGPL-2.1、代码编辑器定位、功能） |
| Android 文本输入文档 | https://developer.android.com/develop/ui/compose/text/user-input | 页面存在，正文被导航截断 |
| Android TextFieldState 参考 | https://developer.android.com/reference/kotlin/androidx/compose/foundation/text/input/TextFieldState | 页面存在，正文被导航截断 |
| Android Room 文档 | https://developer.android.com/training/data-storage/room | 页面存在，正文被导航截断 |
| Android RenderEffect 参考 | https://developer.android.com/reference/android/graphics/RenderEffect | 页面存在，正文被导航截断 |

## 尝试过但不可用的通道

- 内置 `web_search`：返回 `HTTP 402 Insufficient Balance`（2026-12-27），全程未使用搜索结果。
- DuckDuckGo HTML 搜索：人机验证页，无结果。
- `https://square.github.io/okhttp/features/sse/`：404，未读取到 OkHttp SSE 官方说明正文；OkHttp SSE 的结论仅基于其公开构件 `okhttp-sse` 的既有认知，标注为未在本次调研中重新核实。

## 未能核实的字段（详见 FEASIBILITY.md / DESIGN-MAPPING.md）

- 火山方舟：流式参数细节、结束标记、上下文长度、限流与实名/开通要求的具体条文。
- OpenAI：定价、上下文（未读取模型页）。
- 自建网关（one-api / new-api 等）：未在本次调研中打开任何网关文档。
- 编辑器长文性能（5 万字滚动、输入、流式追加、撤销栈）：无公开实测数据，本次也无法实测（阶段 0 不写代码）。
- account-atlas 上游仓库：未打开，Atlas 数值全部以任务书摘要为准。
