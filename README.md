# msm8998-common

UniXNU 的 MSM8998（骁龙 835）共享 SoC profile。设备仓库（如 `UniXNU-chiron`，小米 MIX 2）通过
`local.toml` 里的 `[[source]] kind = "soc" name = "msm8998" local = "../UniXNU-msm8998-common"` 引用本仓库，
CI 里则直接 checkout 成同级目录 `UniXNU-msm8998-common`。

## 内容

| 路径 | 作用 |
|---|---|
| `soc.toml` | SoC 级元数据、组件清单 |
| `configs/msm8998.config` | 与板级无关的内核配置片 |
| `runtime.dtb` | 小米 MIX 2（chiron）原厂设备树，425,571 字节 |
| `tools/regenerate-dtsi.sh` | 用 dtc 从 `runtime.dtb` 现生成 `dts/msm8998-v2.1.dtsi` |
| `dts/msm8998-v2.1.dtsi` | **派生物，不入库**（见下） |
| `patches/xnu/series` | SoC 级 XNU 补丁序列（目前为空） |
| `kits/README.md` | SoC 级平台代码目录（目前为空） |

## 为什么 dtsi 不进库

`dts/msm8998-v2.1.dtsi` 是 `runtime.dtb` 的 `dtc -I dtb -O dts` 反编译结果（642 KB）。它是派生物：
把它当源码提交，等于多养一份随时会和 DTB 漂移的副本。构建与校验时现生成：

```bash
bash tools/regenerate-dtsi.sh                                  # 默认用仓库根目录的 runtime.dtb
bash tools/regenerate-dtsi.sh /path/to/runtime.dtb            # 换机器时传路径
```

设备仓库的 `scripts/verify-dts.sh` 会验证整条链路：反编译结果与 dtsi 一致、dtsi 编回的 DTB 与原厂
DTB 逐字节相同、`dts/chiron.dts` 能编过并通过语义检查。

## 替换 runtime.dtb

换了机子或换了固件版本，直接用新的 `runtime.dtb` 覆盖根目录同名文件即可；所有 dtsi 的生成与校验
都以它为准，不需要手工改一行 dts。
