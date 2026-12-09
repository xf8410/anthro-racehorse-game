# 台服 · 賽馬娘Pretty Derby 2.18.7（Android / arm64-v8a）

与仓库根目录那份**日服**存档区分：这份是**台服（繁體中文）**客户端，包名、版本、分包字节数都不同。

| 项 | 值 |
| --- | --- |
| 名称 | 賽馬娘Pretty Derby |
| 包名 | `com.komoe.kmumamusumegp` |
| 版本 | 2.18.7 |
| ABI | arm64-v8a |
| 类型 | Split APK（主包 + `arm64_v8a` 配置分包） |
| 主包 | `main.apk` · 192,267,813 字节 · 7 段 |
| 配置分包 | `config.arm64_v8a.apk` · 82,786,095 字节 · 3 段 |
| 段大小 | 31,457,280 字节（30 MiB），最后一段为余数 |

## 拼接

```sh
cd tw-2.18.7
bash merge.sh          # 或 powershell -File merge.ps1
sha256sum -c SHA256SUMS
```

期望结果：

```
1887112fdcacc2f4e04e16d1d4f6a5615f1f64f3caac35597ff045365fffad9e  main.apk
488e2abc7f50969d4930cde4ff2974b36ab1d3f2fdf761e5db1d9f054ea18b37  config.arm64_v8a.apk
```

## 安装

```sh
adb install-multiple -r -d main.apk config.arm64_v8a.apk
```

手机侧用 SAI / MT 管理器多选两个包一起装；单独装主包会启动即退（缺 native 库）。

## 用途

- 作为 UmaPatcher / Hachimi 打补丁的**基包**输入（台服包名 `com.komoe.kmumamusumegp`）
- 归档原始未改动客户端，便于比对某个版本到底改了什么

未改动、未重签名、未重打包，段拼起来与原机 `pm path` 导出的 base.apk / split_config.arm64_v8a.apk 逐字节一致。
