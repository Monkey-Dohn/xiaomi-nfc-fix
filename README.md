# NFC 修复方案（提取自 Redmi M2007J17C）

提取日期：2026-11-30
设备：Redmi M2007J17C（gauguinpro）· HyperOS 17 · OS4.0.5.0.XPCCNXM

---

## 快速开始

```
双击 install.bat            安装两个模块并重启
install.bat verify          验证修复是否生效
install.bat uninstall       卸载
```

或者手机端手动：把 `原始文件/` 下的两个 zip 用 Magisk App「从本地安装」。

---

## 这套修复解决了什么

| 问题 | 症状 | 修复 |
|---|---|---|
| ① `AbstractMethodError` | 一打开 NFC 就崩 | 给 `IMiNfcAdapter$Default` 补 `startMtaIntent` / `cancelMtaIntent` 空实现 |
| ② `nfc.fw.dnld_force` 卡死 | 「NFC 一键修复」永远失败 | 守护进程每秒检查，发现 `=1` 就重置为 `0` |

---

## 目录说明

```
NFC修复方案/
├── README.md                       ← 本文件
├── NFC修复方案.md                  ← 完整技术文档（原理 / 步骤 / 源码 / 验证）
├── install.bat                     ← 一键安装 / 卸载 / 验证
├── pack_modules.py                 ← 重新打包模块用（改了源码后跑这个）
│
└── 原始文件/
    ├── nfc_mta_fix.zip             ← 可直接刷的模块①
    ├── nfc_repair_watch.zip        ← 可直接刷的模块②
    │
    ├── 模块/
    │   ├── nfc_mta_fix/
    │   │   ├── module.prop
    │   │   ├── post-fs-data.sh     ← bind mount 兜底逻辑
    │   │   └── system_ext/framework/
    │   │       └── com.xiaomi.nfc.jar    ← 修补后的 jar（9276 字节）
    │   └── nfc_repair_watch/
    │       ├── module.prop
    │       ├── service.sh
    │       └── watch.sh
    │
    └── 反编译/
        └── smali/com/xiaomi/nfc/   ← 9 个反编译类，含完整源码
            ├── IMiNfcAdapter.smali               接口定义（29 方法）
            ├── IMiNfcAdapter$Stub.smali          Binder 服务端
            ├── IMiNfcAdapter$Stub$Proxy.smali    Binder 客户端
            ├── IMiNfcAdapter$Default.smali       ★ 修复点
            ├── MiNfcAdapter.smali                对外封装
            ├── MiNfcAdapter$1.smali
            ├── MiNfcAdapter$DiscoveryParams.smali
            ├── MiNfcAdapter$SynchronousExecutor.smali
            └── MiNfcConstants.smali              常量定义
```

---

## 核心代码（复制即用）

### 模块①  `nfc_mta_fix/post-fs-data.sh`

```sh
#!/system/bin/sh
MODDIR=${0%/*}
SRC="$MODDIR/system_ext/framework/com.xiaomi.nfc.jar"
DST="/system_ext/framework/com.xiaomi.nfc.jar"
if [ "$(stat -c %s "$DST" 2>/dev/null)" != "$(stat -c %s "$SRC" 2>/dev/null)" ]; then
  mount -o bind "$SRC" "$DST"
fi
```

### 模块②  `nfc_repair_watch/watch.sh`

```sh
#!/system/bin/sh
RP=/product/bin/resetprop
[ -x "$RP" ] || RP=/system/bin/resetprop
while true; do
  if [ "$(getprop nfc.fw.dnld_force)" = "1" ]; then
    "$RP" -n nfc.fw.dnld_force 0
  fi
  sleep 1
done
```

### 补丁内容（`IMiNfcAdapter$Default.smali` 末尾追加）

```smali
.method public startMtaIntent(I)Z
    .locals 1
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method public cancelMtaIntent()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method
```

---

## 当前设备状态

```
[✓] nfc_mta_fix        启用中
[✓] nfc_repair_watch   启用中
[✓] bind mount 已挂载
    /dev/block/sda35 on /system_ext/framework/com.xiaomi.nfc.jar type f2fs
[✓] NFC 服务进程正常
    vendor.nxp.hardware.nfc@2.0-service
    com.android.nfc
[✓] 无 AbstractMethodError
[✓] vendor.qti.nfc.fwver = 01.10.55
```

---

## 适用范围（重要）

**只适用于**：
- 小米 / Redmi 设备
- 刷了**移植 ROM**（框架层比 `com.xiaomi.nfc.jar` 新）
- 报错是 `AbstractMethodError` 且指向 `IMiNfcAdapter` 的缺失方法

**原生小米 ROM 不需要这两个模块。**

其他平台的 NFC 框架完全不同：

| 品牌/平台 | 框架路径 |
|---|---|
| 华为 | `/system/framework/com.huawei.nfc*.jar` |
| OPPO / vivo | 各自的 NFC framework |
| MTK | `com.mediatek.nfc` |

但**核心思路可复用**：
> AIDL 接口新增方法 → 老版本 `Default` 桩缺实现 → 补空实现（返回安全默认值）

---

## 出问题怎么办

### 模块装完 NFC 反而更坏

```bash
adb shell su -c "touch /data/adb/modules/nfc_mta_fix/remove /data/adb/modules/nfc_repair_watch/remove"
adb reboot
```

重启后 Magisk 自动删除这两个模块目录。

### 急救（无法开机时）

Magisk 安全模式：开机时按住音量下键，或：

```bash
adb shell su -c "touch /data/adb/modules/nfc_mta_fix/disable"
adb reboot

### 想改包名/方法签名

1. 改 `原始文件/反编译/smali/` 下的源码
2. 用 apktool 重新打包成 jar
3. 替换 `原始文件/模块/nfc_mta_fix/system_ext/framework/com.xiaomi.nfc.jar`
4. 跑 `pack_modules.py` 重新生成 zip
5. 重新 `install.bat`
