# kits

SoC 级共享平台代码放这里（`kits/<name>/Kit.toml` + 源码），由设备 `board.toml` 的
`[components] include` 或 `[kernel] archives` 引用。

当前为空：MSM8998 的 GPU（Adreno 540 / A540）与 UFS 平台操作还没有合格实现。
GPU 的寄存器契约已在设备仓库记录（A540 窗口、IRQ、GPMU、电源表），但驱动本体未完成；
存储的硬件清单（控制器/PHY/ICE/GCC/GPT）已完成并离线校验，见设备仓库 `package/ufs/`。
