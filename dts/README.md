# dts/

`msm8998-v2.1.dtsi` 不在这里提交：它是仓库根 `runtime.dtb` 的 `dtc -I dtb -O dts` 反编译结果，
由 `tools/regenerate-dtsi.sh` 现场生成。CI 与本地校验都用这个脚本，保证只有一个数据来源。
