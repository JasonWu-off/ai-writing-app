# 工具链固定版本与本地探测规则

> 依据：监督方 REVIEW-04 裁定——verify 的 env 阶段负责定位并设定 `JAVA_HOME`/`ANDROID_HOME`，不依赖系统 PATH；确实缺失才安装固定版本并记录。所有工具安装在仓库外或 `.tools/`（已忽略），不入库。

## 1. 固定版本

| 工具 | 固定版本／位置 | 校验与说明 |
|---|---|---|
| gitleaks | `8.30.1`，由 `scripts/verify/bootstrap-gitleaks.sh` 自动下载到 `<repo>/.tools/gitleaks/8.30.1/<platform>/gitleaks[.exe]` | 官方 release `v8.30.1`；SHA-256 固定如下；校验失败拒绝使用；实际版本写入 verify 报告 |
| JDK | Eclipse Temurin `17.0.21.1+2`（OpenJDK `17.0.21.1`，2026-11-17） | 本机已安装至 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`（非仓库）；verify 在 `~/.dsh/tools/jdk*` 自动发现。CI 用 `actions/setup-java@v4` Temurin 17 |
| Android SDK | 本机 `C:\Users\shouj\AppData\Local\Android\Sdk` | platforms `android-34`、`android-35`、`android-36`（`android-35` 于 WP-1.0 用 sdkmanager 安装）；build-tools `34.0.0`、`35.0.0`、`36.0.0`；verify 自动发现并 export `ANDROID_HOME`。CI 用 `android-actions/setup-android@9fc6c4e9069bf8d3d10b2204b1fb8f6ef7065407`（v3） |
| Gradle | `8.11.1`（wrapper，`services.gradle.org/distributions/gradle-8.11.1-bin.zip`，WP-1.0 固定） | env 阶段解析 `gradle/wrapper/gradle-wrapper.properties` 并打印；`./gradlew --version` 实测 Gradle 8.11.1、Launcher JVM 17.0.21.1 |
| AGP／Kotlin | AGP `8.7.3`／Kotlin `2.0.21`（`gradle/libs.versions.toml`，WP-1.0 固定） | Compose 编译器插件 `org.jetbrains.kotlin.plugin.compose` 同 Kotlin 版本；env 阶段解析并打印 |
| Licensee | `app.cash.licensee` `1.14.1`（Gradle 插件，WP-1.0 接入） | `license` 阶段运行 `./gradlew --no-daemon licensee`；策略与 `config/license-allowlist.txt` 对齐，报告在 `app/build/reports/licensee/` |
| bash／git | 本机 Git for Windows（Git Bash 5.3.15，MINGW64_NT-10.0-26100） | verify 由 Git Bash 运行；CI 用 ubuntu-latest 的 bash |

### gitleaks v8.30.1 资产校验和（来自官方 `gitleaks_8.30.1_checksums.txt`）

| 平台 | 资产 | SHA-256 |
|---|---|---|
| windows_x64 | `gitleaks_8.30.1_windows_x64.zip` | `d29144deff3a68aa93ced33dddf84b7fdc26070add4aa0f4513094c8332afc4e` |
| linux_x64 | `gitleaks_8.30.1_linux_x64.tar.gz` | `551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb` |
| linux_arm64 | `gitleaks_8.30.1_linux_arm64.tar.gz` | `e4a487ee7ccd7d3a7f7ec08657610aa3606637dab924210b3aee62570fb4b080` |
| darwin_x64 | `gitleaks_8.30.1_darwin_x64.tar.gz` | `dfe101a4db2255fc85120ac7f3d25e4342c3c20cf749f2c20a18081af1952709` |
| darwin_arm64 | `gitleaks_8.30.1_darwin_arm64.tar.gz` | `b40ab0ae55c505963e365f271a8d3846efbc170aa17f2607f13df610a9aeb6a5` |

来源：`https://github.com/gitleaks/gitleaks/releases/download/v8.30.1/…`（2026-12-28 联网获取校验和文件；本机下载的 windows_x64 资产校验通过）。

## 2. env 阶段发现顺序

- JDK：`JAVA_HOME/bin/java` → `<repo>/.tools/jdk*/bin/java` → `~/.dsh/tools/jdk*/bin/java` → Android Studio JBR → `C:\Program Files\Java`／Eclipse Adoptium／Microsoft／Zulu → `/usr/lib/jvm/*`。找到后 export `JAVA_HOME` 并打印 `java -version` 首行。
- Android SDK：`ANDROID_HOME` → `ANDROID_SDK_ROOT` → `~/AppData/Local/Android/Sdk` → `~/Android/Sdk` → `/usr/local/lib/android/sdk` → `/opt/android-sdk`。找到后 export `ANDROID_HOME`。
- 找不到 JDK 或 SDK：env 阶段 FAIL；不静默跳过。

## 3. 本机安装记录（2026-12-28）

- 常见路径均未发现 JDK；按 REVIEW-04 从 Adoptium 官方 API 获取 Temurin 17.0.21.1+2 Windows x64 zip（191,150,540 字节），解压到 `C:\Users\shouj\.dsh\tools\jdk-17.0.21.1+2`，验证 `java -version` 输出 `openjdk version "17.0.21.1" 2026-11-17`。
- gitleaks 首次由 `verify` 自动下载到仓库内 `.tools/`，该目录被 `.gitignore` 排除；未使用系统安装，未写入 PATH。
- 注意：GitHub Actions 工作流引用的动作已按监督方 REVIEW-12 加严裁定改为**完整提交 SHA 固定**（标签仅作行尾注释）：`actions/checkout@11d5960a326750d5838078e36cf38b85af677262`（v4）、`actions/setup-java@cf277c60eb25467037889841efdb72551f06f6c3`（v4）、`android-actions/setup-android@9fc6c4e9069bf8d3d10b2204b1fb8f6ef7065407`（v3）、`actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02`（v4）。解析日期 2026-12-28（`git ls-remote` 各上游仓库）。当前无远程环境下工作流尚未实际运行；首次推送后由监督方随首个 PR 验收 CI 实跑结果。更新任何动作 SHA 须走保护路径申请。
- WP-1.0 追加安装记录（2026-12-28）：首次 `assembleDebug` 因 `androidx.core:core-ktx:1.15.0` 要求 compileSdk ≥35 而当前 SDK 缺 `android-35` 失败；用 `sdkmanager "platforms;android-35"` 安装成功（退出码 0），`app/build.gradle.kts` 设 `compileSdk = 35`、`targetSdk = 34`、`minSdk = 26`。SDK 安装位于用户目录，不属于仓库内容。
