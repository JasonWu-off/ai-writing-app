# DESIGN-MAPPING —— 设计落地预研（Atlas → Compose Material 3）

> 阶段 0 交付物 3/4。日期：2026-12-27。
> **权威声明**：本项目视觉数值的唯一权威是任务书给出的 **Atlas 参数摘要**。本文件里出现的所有数值要么直接来自该摘要（标「Atlas」），要么是 M3 默认值/工程换算（标「M3 默认」/「换算」）；摘要未覆盖的一律标「未核实」，不现场发明。
> 图库模板「和行」只在本文件 §6 作**版式结构**参考（见 [research/template-hexing-notes.md](../research/template-hexing-notes.md)），不进入配色与数值，不进入 PRD。

## 1. 设计原则与落地形态

- 深色为默认；浅色映射一并给出（浅色缺失的 token 列「未核实」）。
- 页面底纯黑、卡面与抬升面为平色；**长列表与重复卡片一律平色**，玻璃只给浮动层（Dock / 底部表 / 菜单 / 弹窗）。
- 玻璃两档：标签栏（Dock）blur 12dp、底部表 blur 34dp，饱和 1.6；**Android 12 及以下自动降级为实色面**（任务书给定实测结论：实时模糊会闪退，不得改回）。
- 动效：弹簧一律临界阻尼（`dampingRatio = 1.0`，无过冲）；按压缩放分档（卡 0.96–0.98、圆钮 0.9、chip 0.94）；页面切换 ≤300ms 带方向横滑。
- 组件规格遵循 Material Design 3（状态层、触控目标、焦点环、无障碍对比度）；与 Atlas 冲突处全部列入 §5 待拍板。
- 界面文字用简体中文；所有布局按视觉中心对齐，截图交付时自查视觉中心偏移。
- 阶段 0 不写 Compose 代码；下面给出的是「映射表 + 实施要点」，不是实现。

## 2. 颜色映射（ColorScheme）

### 2.1 深色（默认）Atlas token

| Atlas token | 值 | 建议 Compose 落点 | 说明 |
|---|---|---|---|
| 页面底 | `#000000` | `background` / `surface` | 纯黑；不用 M3 tonal elevation |
| 卡面 | `#1C1C1E` | `surfaceContainer`（或 `surfaceContainerLow`，二选一在阶段 1 固定） | 分组卡、列表卡 |
| 抬升面 | `#2C2C2E` | `surfaceContainerHigh` | 抬升层（非玻璃） |
| 主文字 | `#F5F5F7`（安卓端可用纯白 `#FFFFFF`） | `onBackground` / `onSurface` | 建议统一 `#F5F5F7`；是否改纯白留拍板（D-COL-03） |
| 次文字 | 主文字 60% | `onSurface.copy(alpha = 0.60f)`（自定义扩展） | 不用 M3 `onSurfaceVariant` 的色调语义 |
| 三级文字 | 主文字 30% | `onSurface.copy(alpha = 0.30f)`（自定义扩展） | 对比度不足，见 §5 C-03 |
| 主蓝 | `#0A84FF` | `primary` | 主操作、链接、选中态强调 |
| 红 | `#FF453A` | `error` | 危险操作、错误 |
| 开关绿 | `#34C759` | 自定义 `atlasGreen`（用于 Switch 选中轨道等） | 不建议映射到 `tertiary` 当通用强调色 |
| 橙 | `#FF9F0A` | 自定义 `atlasOrange`（警示/提示） | 同上，不映射 `secondary` |
| 分隔线 | 白 10%，0.5dp | `outlineVariant.copy(alpha = 0.10f)` 或自定义 `atlasDivider` | 行间分隔；用 `HorizontalDivider(thickness = 0.5.dp)` |
| 玻璃层 | 两档 blur 12/34dp，饱和 1.6 | 非 ColorScheme；自定义 modifier | 底色/透明度 Atlas 未给出 → **未核实**（D-COL-05） |

### 2.2 浅色 Atlas token

| Atlas token | 值 | 建议 Compose 落点 | 状态 |
|---|---|---|---|
| 页面底 | `#F2F2F7` | `background` | Atlas |
| 卡面 | `#FFFFFF` | `surface` / `surfaceContainer` | Atlas |
| 主蓝 | `#007AFF` | `primary` | Atlas |
| 主文字 / 次文字 / 三级文字 | — | `onSurface` 等 | **未核实**（任务书未给浅色文字色与透明度） |
| 抬升面 | — | `surfaceContainerHigh` | **未核实** |
| 红 / 绿 / 橙 | — | `error` 等 | **未核实**（是否沿用深色值未说明） |
| 分隔线 | — | `outlineVariant` | **未核实** |
| 玻璃层 | — | — | **未核实** |

### 2.3 语义色与 on-color

| 角色 | 深色值 | 建议 | 状态 |
|---|---|---|---|
| `onPrimary` | 未给出 | 候选：白 `#FFFFFF`（对比度约 3.6:1，仅够大号文字/图形）或黑 `#000000`（约 5.8:1） | **未核实**，D-COL-02 |
| `onError` | 未给出 | 候选白/黑 | **未核实** |
| `primaryContainer` / `onPrimaryContainer` / `secondary*` / `tertiary*` / `surfaceTint` / `inverse*` / `scrim` | 未给出 | 阶段 1 前需拍板：要么补齐 Atlas 值，要么声明这些 M3 槽位沿用 M3 基线且不用于 Atlas 视觉 | **未核实**，D-COL-04 |

> 说明：M3 的 `ColorScheme` 是固定槽位集合，Atlas 只给了 9 个深色值与 3 个浅色值。未给出的槽位不得擅自填「看起来差不多」的数值，统一列入未核实/决策清单。

## 3. 字体映射（Typography）

### 3.1 Atlas 字阶

| Atlas 名称 | 字号 | 字重 | 行高（= 字号 × 1.25） | 建议落点 |
|---|---|---|---|---|
| 大标题 | 34sp | Bold (700) | 42.5sp | 自定义 `atlasLargeTitle`（不用 M3 `displaySmall` 36sp） |
| 区块标题 | 22sp | Bold (700) | 27.5sp | 自定义 `atlasSectionTitle`；可同时覆盖 `titleLarge`（M3 默认 22sp） |
| 行标题 | 17sp | **未核实**（摘要只给字号） | 21.25sp | 自定义 `atlasRowTitle`；M3 无 17sp 槽位（`titleMedium` 16sp） |
| 行副标题 | 13.5sp | **未核实** | 16.875sp | 自定义 `atlasRowSubtitle`；M3 无 13.5sp 槽位 |
| 分组小标题 | 13sp | **未核实** | 16.25sp | 自定义 `atlasGroupCaption` |
| 脚注 | 13sp | **未核实** | 16.25sp | 自定义 `atlasFootnote` |

### 3.2 与 M3 默认字阶的差异（M3 baseline，本次未逐项抓取官方页核对，以阶段 1 锁定版本为准）

| M3 槽位 | 默认字号/行高 | 与 Atlas 的关系 |
|---|---|---|
| displayLarge / Medium / Small | 57 / 45 / 36sp | Atlas 无对应；App 内不使用 |
| headlineLarge / Medium / Small | 32 / 28 / 24sp | Atlas 无对应 |
| titleLarge | 22sp | 与 Atlas 区块标题字号相同；字重默认 Regular，需改 Bold |
| titleMedium / Small | 16 / 14sp | 与 17 / 13.5 不同 |
| bodyLarge / Medium / Small | 16 / 14 / 12sp | 与 17 / 13.5 / 13 不同 |
| labelLarge / Medium / Small | 14 / 12 / 11sp | Atlas 无对应 |

**实施要点**：

- 在 `Typography` 中保留 M3 默认槽位供 M3 组件（按钮、输入框、菜单等）使用；Atlas 六档另建扩展 `TextStyle`（如 `AtlasTypography`），页面正文一律用 Atlas 样式。M3 组件文字是否也要改成 Atlas 字阶 → **未核实**，D-TYP-03。
- 行高用 `lineHeight = fontSize * 1.25`（sp）表达；注意 Android 字体缩放 `fontScale > 1` 时需检查是否裁切（阶段 1 实测）。
- 字体家族（FontFamily）Atlas 未给出 → **未核实**（D-TYP-02）：候选系统默认字体（`FontFamily.Default`）或思源/Noto Sans CJK；数字是否用等宽数字未说明。
- 行标题/副标题/小标题/脚注的字重未给出 → **未核实**（D-TYP-01），阶段 1 前拍板，不擅自填。

## 4. 形状映射（Shapes）

| Atlas 规格 | 值 | 建议 Compose 落点 | 说明 |
|---|---|---|---|
| 图标块圆角 | 边长 × 0.235（squircle） | 自定义 `Shape`（`GenericShape`/`Path` 绘制） | `RoundedCornerShape` 是圆弧，不是 squircle；具体曲线类型（连续曲率/超椭圆）**未核实**，D-SHP-02 |
| 分组卡 | 14dp | `shapes.medium = RoundedCornerShape(14.dp)`（或自定义 `atlasGroupCard`） | 若 M3 组件的 medium 槽位（如 Card 默认 12dp）改用它，需评估对 M3 组件默认外观的影响 |
| 大面板 | 26dp | `shapes.large = RoundedCornerShape(26.dp)`（或 `atlasPanel`） | |
| 对话框 | 28dp | `shapes.extraLarge = RoundedCornerShape(28.dp)` | 与 M3 默认 extraLarge 相同 |
| 底部表顶部 | 34dp（仅顶部两角） | `ModalBottomSheet` 的 `shape = RoundedCornerShape(topStart = 34.dp, topEnd = 34.dp)` | M3 Shapes 槽位是四角同值，无法表达「仅顶部」，需组件级覆写 |
| 按钮 / chip / 输入框 / 菜单 / 小卡片等 M3 组件圆角 | — | M3 默认（extraSmall 4 / small 8 / medium 12 / large 16 / extraLarge 28） | Atlas 未覆盖 → **未核实**（D-SHP-01）：是沿用 M3 默认，还是也要按比例/统一数值，需拍板 |

## 5. 间距与布局映射

| Atlas 规格 | 值 | 落地要点 |
|---|---|---|
| 内容左右边距 | 20dp | 页面正文区 `padding(horizontal = 20.dp)` |
| 分组卡左右 | 16dp | 分组容器 `padding(horizontal = 16.dp)`（比正文多出 4dp 内缩，卡内文字再内边距） |
| 组顶 | 14dp | 分组之间/组标题上方 14dp |
| 内容底部留白 | ≥110dp | 滚动内容 `contentPadding.bottom ≥ 110.dp`，给悬浮 Dock 让位 |
| 悬浮玻璃 Dock | 整屏宽 − 左右各 18dp；高 58dp；全圆角胶囊；离底 = 导航栏 inset + 6dp | `Modifier.padding(horizontal = 18.dp).height(58.dp)`，`RoundedCornerShape(percent = 50)`；`bottom = navigationBarsPadding() + 6.dp`；实现为浮在内容之上的独立层 |
| Dock 选中态 | 滑块垫横向弹簧滑动，不是变色块 | 用 `Animatable`/`animateDpAsState` 驱动滑块 x 位置，`spring(dampingRatio = 1.0f, stiffness = ?)`；**stiffness 未核实**（D-MOT-01） |
| Dock 内部布局 | — | 图标尺寸、文字标签字号、内边距、项数 Atlas 未给出 → **未核实**（D-LAY-01） |
| 卡片内边距 / 行高 / 触控高度 | — | 未给出 → **未核实**（D-LAY-02）；触控目标按 M3 最小 48dp 执行 |
| 状态栏 / 标题栏 / 安全区顶部 | — | 未给出 → **未核实**（D-LAY-03） |
| 键盘弹出时 Dock 行为 | — | 未说明：隐藏、上移或让位 → **未核实**（D-LAY-04） |

## 6. 版式结构参考（仅来自模板「和行」，不取数值）

模板可借鉴的结构手法（详见 [research/template-hexing-notes.md](../research/template-hexing-notes.md)）：

1. 编辑式主视觉 + 叠加标题（可用于文档封面/空状态/大纲页头，但主视觉素材与 Atlas 无图像规范，**未核实**是否允许插画）。
2. 大号数字 KPI（可用于字数统计：总字数、今日字数）。
3. 「标题 + 次要说明 + 右侧元信息」的行式列表（可直接映射文档列表、版本列表、AI 动作菜单）。
4. 分段切换（可用于大纲/正文/预览等视图切换，选中态需按 Atlas 的滑块/主蓝规则重画，不沿用模板下划线样式）。
5. 时间线节点（可用于版本历史的时间轴呈现）。
6. 详情页定义列表（可用于文档信息/统计详情）。
7. 清单的进度与计数汇总（可用于大纲完成度、目标字数进度）。

**不采用**：模板的墨蓝/金/纸白配色、15px 基准字号、实色贴底导航栏、衬线/手写体标题、版画素材、`max-width:520px` 等具体数值。

## 7. 组件对照表（M3 / 自定义 → Atlas）

| 界面元素 | 基础组件（M3 / Compose） | Atlas 覆写要点 | 状态 |
|---|---|---|---|
| 悬浮 Dock | 无直接对应（`NavigationBar` 是贴底实色，不符合）；自定义 `Box + Row` | 宽高/位置/胶囊/滑块弹簧/玻璃 blur 12dp/降级实色 | 规格部分未核实（D-LAY-01、D-COL-05） |
| 底部表 | `ModalBottomSheet` | 顶部圆角 34dp；blur 34dp + 饱和 1.6；≤Android 12 实色；拖拽把手规格未核实 | 部分未核实 |
| 菜单 | `DropdownMenu` / 自定义浮层 | 玻璃（档位未核实：12 还是 34？→ D-GLS-01）；圆角未核实 | 未核实 |
| 弹窗 | `AlertDialog` / `BasicAlertDialog` | 圆角 28dp；玻璃；按钮主蓝 | 圆角已给；玻璃档位未核实 |
| 分组卡 | `Card` / `Surface` | 圆角 14dp；卡面 `#1C1C1E`；平色无 tonal elevation；按压缩放 0.96–0.98 | 规格已给；内边距未核实 |
| 大面板 | `Surface` | 圆角 26dp；抬升面 `#2C2C2E` | 规格已给 |
| 列表行（文档/版本/动作） | `ListItem` 或自定义 `Row` | 行标题 17sp、副标题 13.5sp；分隔线白 10% 0.5dp；平色 | 行高/内边距/字重未核实 |
| 圆钮（图标按钮） | `IconButton` / `FilledIconButton` | 主蓝或抬升面；按压缩放 0.9；触控 ≥48dp；图标块 squircle 0.235×边长 | 直径未核实 |
| Chip（AI 动作预设/改写指令） | `FilterChip` / `AssistChip` / `SuggestionChip` | 按压缩放 0.94；选中态主蓝；圆角未核实 | 部分未核实 |
| 开关 | `Switch` | 选中轨道 `#34C759`；其余按 M3 | 关闭态颜色未核实 |
| 按钮 | `Button` / `TextButton` | 主蓝 `#0A84FF`；圆角与高度未核实；状态层按 M3 | onPrimary 未核实（D-COL-02） |
| 输入框 | `BasicTextField`（编辑页自研）/ `OutlinedTextField`（设置页） | 编辑页纯文本、光标与选区色建议主蓝；设置页输入框圆角/描边未核实 | 未核实 |
| 分隔线 | `HorizontalDivider` | 白 10%，0.5dp | 已给 |
| 搜索框 | `SearchBar` / `OutlinedTextField` | 样式未核实 | 未核实 |
| 字数统计 | 自定义文本 | 用 Atlas 脚注 13sp 或行副标题 13.5sp（用哪档未核实） | 未核实 |
| 流式草稿区 | 自定义（`Surface` + 文本 + 停止/采纳/丢弃按钮） | 圆角、底色、按钮排布未核实 | 未核实 |

## 8. 动效映射

| Atlas 规则 | 落地建议 | 与 M3 的关系 |
|---|---|---|
| 弹簧一律临界阻尼 `dampingRatio = 1.0`，无过冲 | `spring(dampingRatio = 1.0f, stiffness = <待定>)`；滑块位移、缩放、页面切换均用 | M3 默认运动弹簧通常带轻微过冲（dampingRatio < 1，具体值随版本未核实）→ 冲突 C-06 |
| 按压缩放：卡 0.96–0.98、圆钮 0.9、chip 0.94 | `animateFloatAsState` + `graphicsLayer { scaleX/scaleY }`，按下缩小、松开回弹（临界阻尼） | M3 用状态层（ripple/overlay）表达按下；缩放为 Atlas 追加 → 冲突 C-07；是否保留 M3 状态层/涟漪未核实 |
| 页面切换 ≤300ms，带方向横滑 | `AnimatedContent` / `NavHost` 转场：进入从右、退出向左（返回反向）；时长取 300ms 或更短 | M3 转场时长/曲线默认值未核实；以 Atlas ≤300ms 为准 |
| 卡片 0.96–0.98 的具体取值 | 三档中取哪一档未核实 → D-MOT-02 | — |
| 弹簧 stiffness | 未给出 → **未核实**（D-MOT-01） | — |

## 9. 玻璃与平台降级

| 项 | 规则 | 落地要点 |
|---|---|---|
| 使用范围 | 仅浮动层：Dock / 底部表 / 菜单 / 弹窗 | 列表、卡片、分组一律平色 |
| 档位 | 标签栏（Dock）blur 12dp；底部表 blur 34dp；饱和 1.6 | 菜单与弹窗归哪档 **未核实**（D-GLS-01） |
| 系统门槛 | Android 12 及以下降级为实色面（实时模糊会闪退，已有实测结论，不得改回） | 按 `Build.VERSION.SDK_INT` 判定：Android 13（API 33）及以上启用玻璃；Android 12（API 32）及以下实色。是否仅限 13+ 还是 12L 另有例外，以任务书「12 及以下降级」为准 |
| 实现路径 | Android 12 引入 `RenderEffect`（模糊）【已核实-API 存在】；Compose 侧如何对背后内容做实时模糊（离屏层捕获/`graphicsLayer` + `RenderEffect`/第三方库）、饱和度 1.6 的 ColorMatrix 组合、性能与耗电 | **未核实**，阶段 1 做技术验证；降级路径必须先于玻璃路径实现并可强制开关 |
| 降级后的实色面 | 用哪个色值（卡面 `#1C1C1E`、抬升面 `#2C2C2E` 还是其他） | **未核实**（D-GLS-02） |
| 玻璃层透明度/描边/阴影 | 未给出 | **未核实**（D-COL-05） |

## 10. Atlas 与 M3 冲突点清单（逐项，待用户拍板）

| ID | 冲突点 | Atlas | M3 默认 | 建议取舍 | 拍板 |
|---|---|---|---|---|---|
| C-01 | 深色底与高度表达 | 页面底纯黑 `#000000`，卡面/抬升面固定平色 | 深色 surface 用色调高度（tonal elevation）由表面色派生 | 以 Atlas 为准：surface 固定 `#1C1C1E`，`surfaceTint` 置透明/不参与；禁用 tonal elevation | 用户 |
| C-02 | 文字层级表达 | 主/次/三级 = 主文字 100% / 60% / 30% 透明度 | `onSurface` / `onSurfaceVariant` 等语义色 | 以 Atlas 为准，自定义 `onSurface.copy(alpha)`；`onSurfaceVariant` 不用于 Atlas 文字 | 用户 |
| C-03 | 三级文字对比度 | 30% 白（在纯黑上约 `#4A4A4C`，对比度约 **2.4:1**） | 无障碍要求正文 ≥4.5:1（大号文字/图形 ≥3:1） | 数值以 Atlas 为准；建议三级文字只用于占位、禁用、装饰性辅助信息，不承载关键正文；若要承载正文需提亮（如 45%–50%）或加下限——属改数值，须用户拍板 | 用户 |
| C-04 | 主蓝上的前景色 | 未给 `onPrimary` | 由 M3 按色调推导（深色主题下 primary 亮色通常配深色 onPrimary） | 建议 `onPrimary = #000000`（对比度约 5.8:1）；白色仅约 3.6:1，不满足普通正文对比度 | 用户 |
| C-05 | 浅色主蓝作为文字 | `#007AFF` | 正文对比度 ≥4.5:1 | 在白底上约 4.0:1：建议主蓝只用于控件/大号文字/图形（≥3:1 达标），正文链接若用主蓝需加深或加下划线；是否接受由用户定 | 用户 |
| C-06 | 弹簧过冲 | 一律临界阻尼 `dampingRatio = 1.0`，无过冲 | M3 默认运动弹簧带轻微过冲 | 以 Atlas 为准：全局 `dampingRatio = 1.0f` | 用户 |
| C-07 | 按压反馈 | 按压缩放（卡 0.96–0.98 / 圆钮 0.9 / chip 0.94） | 状态层（ripple / overlay） | 以 Atlas 缩放为准；建议保留 M3 状态层/涟漪并叠加缩放（两者不互斥），触控目标与焦点环按 M3 | 用户 |
| C-08 | 圆角体系 | 14 / 26 / 28 / 34（顶部）dp + 图标块 squircle 0.235×边长 | Shapes 槽位 4 / 8 / 12 / 16 / 28dp，四角同值 | 以 Atlas 为准：medium=14、large=26、extraLarge=28；底部表组件级覆写顶部 34dp；squircle 自定义 Shape；其余 M3 组件圆角未覆盖，需拍板是否沿用 M3 默认 | 用户 |
| C-09 | 底部导航形态 | 悬浮玻璃胶囊 Dock，宽−36、高 58、离底 inset+6、滑块弹簧 | `NavigationBar` 贴底、高 80dp、实色/表面色、选中为指示器+变色 | 以 Atlas 为准：不用 `NavigationBar`，自研 Dock | 用户 |
| C-10 | 表面材质 | 仅浮动层玻璃；列表与卡片平色 | M3 表面为平色 + tonal elevation；无玻璃规范 | 以 Atlas 为准：玻璃只给浮动层；M3 组件默认表面在浮动层内改用玻璃容器 | 用户 |
| C-11 | 字阶 | 34 / 22 / 17 / 13.5 / 13 / 13sp，行高 1.25× | 15 个固定槽位（57…11sp） | 以 Atlas 为准：Atlas 样式用自定义 TextStyle；M3 组件内部文字是否同步改 Atlas 字阶需拍板 | 用户 |
| C-12 | 平台降级 | Android 12 及以下实色 | M3 无对应规范 | 以 Atlas 为准：API ≤32 实色，≥33 玻璃；不提供改回开关（或仅调试用） | 用户 |
| C-13 | 颜色语义槽位 | 只给主蓝/红/绿/橙四个语义色 | 需要 primary/secondary/tertiary/container 等整套槽位 | 绿=开关、橙=警示，不硬塞进 secondary/tertiary 当装饰色；其余槽位补齐方式待拍板（D-COL-04） | 用户 |
| C-14 | 选中态表达（Dock） | 滑块垫横向弹簧滑动，不是变色块 | NavigationBar 选中项变色 + 指示器胶囊 | 以 Atlas 为准：滑块为选中指示；是否仍保留图标/文字变色强调 → 未核实（D-DOCK-02） | 用户 |

## 11. 未核实项清单（设计数值，不得擅自发明）

| ID | 未核实项 | 影响 | 建议获取方式 |
|---|---|---|---|
| D-COL-01 | 浅色主题：主文字/次/三级文字、抬升面、红绿橙、分隔线、玻璃层 | 浅色无法完整实现 | 用户提供 Atlas 浅色完整 token，或授权阶段 1 按深色规则推导（需拍板） |
| D-COL-02 | `onPrimary` / `onError` 等前景色 | 按钮对比度 | 建议见 C-04 |
| D-COL-03 | 主文字用 `#F5F5F7` 还是纯白 | 细微色差 | 建议统一 `#F5F5F7`，安卓可读性差异极小 |
| D-COL-04 | M3 其余 ColorScheme 槽位（secondary/tertiary/container/inverse/scrim/surfaceTint 等） | 部分 M3 组件（Chip、Snackbar 等）默认配色 | 用户补值，或声明这些组件只用 Atlas 四色+中性面 |
| D-COL-05 | 玻璃层底色/透明度/描边/阴影 | 玻璃观感 | 阶段 1 原型视觉验证后拍板 |
| D-TYP-01 | 行标题 17、行副标题 13.5、分组小标题 13、脚注 13 的字重 | 层级观感 | 用户补 Atlas 字重 |
| D-TYP-02 | 字体家族；数字是否等宽 | 字体与观感 | 用户补规范或授权用系统默认字体 |
| D-TYP-03 | M3 组件内文字是否套用 Atlas 字阶 | 按钮/输入框/菜单文字大小 | 建议 M3 组件沿用 M3 字阶，页面内容用 Atlas 字阶 |
| D-SHP-01 | 按钮/chip/输入框/菜单/小卡片的圆角 | 组件观感 | 用户补规范，或沿用 M3 默认 |
| D-SHP-02 | squircle 的具体曲线（连续曲率/超椭圆指数） | 图标块形状 | 用户补参数或授权按边长×0.235 圆角近似 |
| D-LAY-01 | Dock 内图标尺寸、标签字号、内边距、项数 | Dock 实现 | 阶段 1 原型视觉验证后拍板 |
| D-LAY-02 | 卡片内边距、列表行高、触控高度（除 M3 最小 48dp） | 密度 | 同上 |
| D-LAY-03 | 状态栏样式、标题栏高度与样式、安全区顶部 | 页面框架 | 同上 |
| D-LAY-04 | 键盘弹出时 Dock 行为 | 编辑体验 | 建议编辑页隐藏 Dock，仅保留 AI 草稿操作条（待拍板） |
| D-MOT-01 | 弹簧 stiffness | 动画手感 | 阶段 1 视觉验证 |
| D-MOT-02 | 卡片缩放取 0.96–0.98 中哪一档 | 手感 | 建议 0.97 |
| D-MOT-03 | 页面切换缓动曲线（仅给了 ≤300ms 与方向） | 转场 | 建议线性/标准减速，待验证 |
| D-GLS-01 | 菜单、弹窗的玻璃档位（12 还是 34） | 观感与性能 | 建议菜单=12dp、弹窗=34dp 或统一 34dp，待拍板 |
| D-GLS-02 | 降级实色面的色值 | 旧系统观感 | 建议用抬升面 `#2C2C2E` 或卡面 `#1C1C1E`，待拍板 |
| D-DOCK-02 | Dock 选中时图标/文字是否变色、是否保留主蓝强调 | 选中态 | 用户补规范 |
| D-ICON-01 | 图标库/线性粗细/尺寸 | 全 App 图标 | 用户补规范或授权选开源线性图标库 |
| D-EMPTY-01 | 空状态、加载、错误、禁用态样式 | 状态覆盖 | 阶段 1 设计补充并交用户确认 |

## 12. 阶段 1 落地顺序建议（设计侧）

1. 先落降级路径：实色主题（深色 + 浅色 token 中已确认部分）+ Dock 几何 + 滑块弹簧 + 按压缩放。
2. 再做玻璃路径（仅浮动层、仅 API ≥33），并保留可强制降级的调试开关用于回归。
3. 页面骨架：文档列表（分组卡 + 行式列表）、编辑页（纯文本 + 选区菜单 + 流式草稿区）、版本历史（时间线/列表）、设置页。
4. 截图自查视觉中心偏移（大标题/主视觉/大号数字与留白的平衡），逐屏交付给用户确认。
