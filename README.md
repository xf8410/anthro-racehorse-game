# 赛马拟人游戏 · Android 客户端分包存档

一款把**赛马拟人化**为角色的养成 + 竞速手游，这里放的是它的 Android 客户端安装包。
因为 GitHub 对单个文件有大小限制，整包被切成若干段（每段 30 MiB）分别存放 —— clone 或下载本仓库后，按下面的步骤拼回去就是原始 APK。

- 游戏类型：赛马拟人（角色 = 拟人化的赛马）· 育成 · 实时竞速
- 客户端结构：**Split APK**，一个主包 + 一个 `arm64_v8a` 配置分包
- 关键点：两个包必须**成对安装**，只装一个会启动即退 / 黑屏 / 卡加载

---

## 一、目录结构

```
.
├── parts/
│   ├── main/
│   │   ├── main.apk.part-001          30 MiB
│   │   ├── main.apk.part-002          30 MiB
│   │   ├── main.apk.part-003          30 MiB
│   │   ├── main.apk.part-004          30 MiB
│   │   └── main.apk.part-005          24.2 MiB
│   └── config/
│       ├── config.arm64_v8a.apk.part-001   30 MiB
│       ├── config.arm64_v8a.apk.part-002   30 MiB
│       └── config.arm64_v8a.apk.part-003   22.8 MiB
├── SHA256SUMS          每段 + 整包的 sha256
├── manifest.json       分段清单（字节数 / sha256）
├── merge.sh            Linux / macOS / Termux 一键拼接
└── merge.ps1           Windows PowerShell 一键拼接
```

拼接后得到两个文件：

| 文件 | 字节数 | 说明 |
| --- | ---: | --- |
| `main.apk` | 151,166,206 | 主包（base），dex + 资源 + 逻辑 |
| `config.arm64_v8a.apk` | 86,775,890 | arm64-v8a 配置分包，native 库与 ABI 资源 |

---

## 二、怎么拼回去

顺序永远是 `part-001 → 最后一段`，**part 文件本身不是 zip，不要单独改后缀安装**。

### Android（MT 管理器 / Termux / 任意终端）

终端里：

```sh
cd 仓库目录
cat parts/main/main.apk.part-*              > main.apk
cat parts/config/config.arm64_v8a.apk.part-* > config.arm64_v8a.apk
```

MT 管理器图形操作：进入 `parts/main/` → 长按 `main.apk.part-001` → **合并文件** → 按 001→005 勾选全部段 → 输出文件名填 `main.apk`；`config` 目录同理（001→002）。

### Linux / macOS

```sh
bash merge.sh
```

脚本会拼接 + 打印两个整包的 sha256，直接和 `SHA256SUMS` 对照即可。

### Windows（cmd）

```bat
copy /b parts\main\main.apk.part-001+parts\main\main.apk.part-002+parts\main\main.apk.part-003+parts\main\main.apk.part-004+parts\main\main.apk.part-005 main.apk
copy /b parts\config\config.arm64_v8a.apk.part-001+parts\config\config.arm64_v8a.apk.part-002+parts\config\config.arm64_v8a.apk.part-003 config.arm64_v8a.apk
```

### Windows（PowerShell）

```powershell
powershell -ExecutionPolicy Bypass -File merge.ps1
```

---

## 三、校验

```sh
# Linux / macOS / Termux
sha256sum main.apk config.arm64_v8a.apk

# 逐段校验
sha256sum -c SHA256SUMS
```

```powershell
# Windows
Get-FileHash main.apk, config.arm64_v8a.apk -Algorithm SHA256
```

拼对了应该是：

```
62c9206c6d02b624b9bbc0b4d8f9cfe62a54de2b7b066062c4db2b2f325d53ca  main.apk
365755f62821a1dcc99a8bbed6230ed2eccae0b27f9ae579654e7079080f838d  config.arm64_v8a.apk
```

对不上＝段顺序错了或有段没下全，重下缺的那段再拼。

---

## 四、安装（split APK）

两个包**一起**装，不要分开装：

```sh
adb install-multiple -r -d main.apk config.arm64_v8a.apk
```

手机上没有 adb：用 **SAI（Split APKs Installer）**、MT 管理器的「APK 安装」多选这两个包，或系统自带的安装器一次选中两个文件。安装前给安装器「未知来源」权限。

常见现象对照：

| 现象 | 原因 |
| --- | --- |
| 点开就退回桌面 | 只装了 `main.apk`，缺 native 库 |
| 黑屏 / 卡在加载 | 配置分包没装，或装到了别的 ABI |
| 提示 `INSTALL_FAILED_INVALID_APK` / 签名冲突 | 拼错段、文件没下全，或设备上已有不同签名的同包名版本（先卸载） |

`config.arm64_v8a` 只适用于 **arm64-v8a** 设备（现在绝大多数手机）。32 位或 x86 设备需要同一版本的对应 ABI 配置分包，本仓库不含。

---

## 五、分段清单

| # | 文件 | 字节数 | sha256（前 16 位） |
| --: | --- | ---: | --- |
| 1 | `parts/main/main.apk.part-001` | 31,457,280 | `3a2fe34be747c23e` |
| 2 | `parts/main/main.apk.part-002` | 31,457,280 | `6f83e646351a230b` |
| 3 | `parts/main/main.apk.part-003` | 31,457,280 | `76a7b91576b1e10a` |
| 4 | `parts/main/main.apk.part-004` | 31,457,280 | `154526710efaf16c` |
| 5 | `parts/main/main.apk.part-005` | 25,337,086 | `6dc92cc7803a4b2a` |
| 6 | `parts/config/config.arm64_v8a.apk.part-001` | 31,457,280 | `1d82247ec491c09a` |
| 7 | `parts/config/config.arm64_v8a.apk.part-002` | 31,457,280 | `992f99dc91bc9a98` |
| 8 | `parts/config/config.arm64_v8a.apk.part-003` | 23,861,330 | `15f15f047794f7bc` |

完整 hash 见 `SHA256SUMS` / `manifest.json`。

---

## 六、说明

- 分段只是绕开单文件大小上限，和游戏内容无关；所有段拼起来就是一个完整的原版 APK，没有改动、没有重打包。
- 仓库只做存档与分发便利，游戏版权归原厂所有，请自行判断使用场景。
- 构建标记：`719` / 构建号 `1796361865`。
