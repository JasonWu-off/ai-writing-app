# WP-1.0 证据记录：工程基线

- 日期：2026-12-28
- 分支：`agent/WP-0`
- 被测提交：`40ea1798df2e6c640becf36f6ea449948c2ebd4a` `build(WP-1.0): add Gradle and Android engineering baseline`
- 状态：已实施，待监督方验收

## 1. 固定版本

| 项 | 版本 | 来源／位置 |
|---|---|---|
| Gradle | `8.11.1` | wrapper `gradle/wrapper/gradle-wrapper.properties` → `https://services.gradle.org/distributions/gradle-8.11.1-bin.zip`；`./gradlew --version` 实测 `Gradle 8.11.1`、Build time 2024-11-20、Launcher JVM `17.0.21.1 (Eclipse Adoptium 17.0.21.1+2)` |
| JDK | Temurin `17.0.21.1+2` | `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（仓库外） |
| AGP | `8.7.3` | `gradle/libs.versions.toml` |
| Kotlin | `2.0.21` | `gradle/libs.versions.toml`；Compose 编译器插件同版本 |
| Licensee 插件 | `app.cash.licensee` `1.14.1` | `gradle/libs.versions.toml`、`app/build.gradle.kts` |
| Android SDK | platforms `android-34`、`android-35`、`android-36`；build-tools `34.0.0`、`35.0.0`、`36.0.0` | 本机 `C:\Users\shouj\AppData\Local\Android\Sdk`；`android-35` 本轮经 `sdkmanager "platforms;android-35"` 安装（退出码 0） |
| app 配置 | `applicationId com.aiwriting.app`；`compileSdk 35`、`targetSdk 34`、`minSdk 26`；`versionName 0.1.0-wp1.0` | `app/build.gradle.kts` |

依赖：Core KTX `1.15.0`、Lifecycle Runtime KTX `2.8.7`、Activity Compose `1.9.3`、Compose BOM `2024.12.01`（ui／ui-graphics／ui-tooling-preview／material3、debug ui-tooling）、JUnit `4.13.2`。模块：`:app`（最小启动壳 `MainActivity`＋`AppInfo`）。Gradle wrapper 脚本与 wrapper jar 取自本机既有项目 `D:\DSHWork\android-agent` 的标准 Gradle wrapper（非产品代码、非外部源码片段）；已设置 `gradlew` 可执行位（100755）。

## 2. 首次失败与修正（事实记录）

- 首次全量 verify（工作区脏、代码尚未提交）build/unit/lint 失败于 `:app:checkDebugAarMetadata`：`androidx.core:core:1.15.0` 与 `androidx.core:core-ktx:1.15.0` 要求依赖方 compileSdk ≥ 35，而 `:app` 当时为 34，且本机 SDK 缺 `android-35`。
- 处理：安装 `platforms;android-35`；`app/build.gradle.kts` 的 `compileSdk` 改为 `35`（`targetSdk` 保持 34、`minSdk` 26）。此为工具链兼容修正，未改变功能范围。
- 修正后工作区全量 verify 退出 0（`out/wp1.0-try2.txt`，`dirty: true`）。

## 3. 干净工作区最终验证

命令：`bash ./verify --report out/wp1.0-clean.txt`（Git Bash；提交 `40ea179` 后工作区干净）

- 退出码 `0`；报告头 `commit: 40ea1798df2e6c640becf36f6ea449948c2ebd4a`、`branch: agent/WP-0`、`dirty: false`、`mode: full`。
- env PASS：`JDK: openjdk version "17.0.21.1" 2026-11-17`；`ANDROID_HOME=/c/Users/shouj/AppData/Local/Android/Sdk`；platforms `android-34 android-35 android-36`；build-tools `34.0.0 35.0.0 36.0.0`；`gradle wrapper: 8.11.1`；`AGP: 8.7.3`；`Kotlin: 2.0.21`。
- build PASS：`bash ./gradlew --no-daemon assembleDebug` 退出 0；产物 `app/build/outputs/apk/debug/app-debug.apk`（9,435,678 字节，忽略入库）。
- unit PASS：`bash ./gradlew --no-daemon test` 退出 0；`AppInfoTest` 1 个用例，0 skipped、0 failures、0 errors。
- lint PASS：`bash ./gradlew --no-daemon lintDebug` 退出 0；报告 `0 errors, 3 warnings`（`targetSdk 34` 非最新提示、`allowBackup` 在 Android 12+ 的 `DataExtractionRules` 提示、未显式设置 `android:icon`）。均为 warning，未阻塞门禁；不声称零警告。
- license PASS：`bash ./gradlew --no-daemon licensee` 退出 0；`licenseeAndroidDebug`／`licenseeAndroidRelease` 完成；校验报告在 `app/build/reports/licensee/`，对未使用的宽松许可证仅打印 WARNING。
- gitleaks PASS：v8.30.1 全历史，0 泄漏。
- tokens／screenshot／arch 如实 SKIP（尚未引入）；connected 如实 SKIP（未发现设备级测试源集，自 S-1 引入）。
- 结论：`RESULT: PASS (exit 0)`；`git status --short` 为空。

## 4. 交付文件（提交 `40ea179`）

`settings.gradle.kts`、`build.gradle.kts`、`gradle.properties`、`gradle/libs.versions.toml`、`gradlew`、`gradlew.bat`、`gradle/wrapper/gradle-wrapper.jar`、`gradle/wrapper/gradle-wrapper.properties`、`app/build.gradle.kts`、`app/src/main/AndroidManifest.xml`、`app/src/main/java/com/aiwriting/app/AppInfo.kt`、`app/src/main/java/com/aiwriting/app/MainActivity.kt`、`app/src/test/java/com/aiwriting/app/AppInfoTest.kt`。

关键文件 SHA-256（提交前快照）：

| 文件 | SHA-256 |
|---|---|
| `settings.gradle.kts` | `e1307f0481024c1bc1eef3c141582e145390b5e2ed86d738f3a6ba938141821f` |
| `build.gradle.kts` | `e752785e37746caf4945aa008157d0b6d66b67c06aa17c220c8ddd4934f127ec` |
| `gradle.properties` | `ef976bbee5807e01754366c5b482e5954beb6ab5949a4c1f930ef20bd9e155c8` |
| `gradle/libs.versions.toml` | `4b716350611adbf2047f168b6a815c2a42df1a6a054e605a0f537fb704046e37` |
| `gradle/wrapper/gradle-wrapper.properties` | `7bad1deb06f5c66440ca06574250101dd4408997939aee99322b31134a2a1124` |
| `gradle/wrapper/gradle-wrapper.jar` | `2db75c40782f5e8ba1fc278a5574bab070adccb2d21ca5a6e5ed840888448046` |
| `app/build.gradle.kts` | `5c30f45a80bb886c277a01c42c20bf098c1c75f13f54e1e3a64244dc1cc2e88f` |
| `app/src/main/AndroidManifest.xml` | `4b3f6ee93ab56eb63d27922138ee67d7b06ed0fc57bd70c7bd21e1f86b0809d0` |
| `app/src/main/java/com/aiwriting/app/AppInfo.kt` | `a7ff157b32045337a7a437b439958a88b22434ee72f8989e4bb6905c4e1d0819` |
| `app/src/main/java/com/aiwriting/app/MainActivity.kt` | `b787b758945377b98a1d9ef026668d2607dda8f6c997167cc6aa50a9bc5c6758` |
| `app/src/test/java/com/aiwriting/app/AppInfoTest.kt` | `be60eb9aea2d1f0663bce8e528adebe8ff300409ec85aeebc390374a2d08737e` |

## 5. 范围与限制

- 本包只做工程基线：最小启动壳，不含任何产品功能、网络、存储、密钥或 tokens 代码；未开始 S-1～S-4。
- `MainActivity` 仅用 MaterialTheme 默认样式显示标题，用作编译打包探针；不是 WP-3 的最终 V1 界面。
- 未做真机装跑（属监督方验收环节）；未在 GitHub Actions 上运行（无远程）；connected 测试未引入。
- 方向 `core:model`／`core:data`／`core:engine`／`feature:*` 按 REVIEW-06 先保留命名约定，本包仅建立 `:app`，其余模块随对应工作包建立。
- Licensee 插件配置在 `app/build.gradle.kts` 中与受保护 allowlist 对齐；若需变更策略，走保护路径申请。
