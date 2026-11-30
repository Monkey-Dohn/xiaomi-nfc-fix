# 手机 NFC 修复方案提取

> 提取自 Redmi M2007J17C（gauguinpro / HyperOS 17 / OS4.0.5.0.XPCCNXM）
> 提取时间：2026-11-30
> 来源：设备上两个 Magisk 模块 `nfc_mta_fix` 与 `nfc_repair_watch`

---

## 一、故障背景

这台机器刷的是**移植 ROM**（高通 gauge 平台 + 小米 HyperOS 17 的混合体），
NFC 栈由骁龙 NXP 驱动 + 小米 MIUI 的 NFC 框架层拼接而成。

移植过程中有两个问题，分别由两个模块修复：

| 问题 | 表现 | 修复模块 |
|---|---|---|
| ① 框架层缺方法实现 | 打开 NFC 就崩 `AbstractMethodError` | `nfc_mta_fix` |
| ② 固件下载标志卡死 | 「NFC 一键修复」永远失败，无真实结果 | `nfc_repair_watch` |

---

## 二、问题①：AbstractMethodError

### 2.1 技术定位

涉及文件：

```
/system_ext/framework/com.xiaomi.nfc.jar
```

这是小米的 NFC 框架 jar，里面有 4 个类：

```
com/xiaomi/nfc/IMiNfcAdapter.smali          ← AIDL 接口定义
com/xiaomi/nfc/IMiNfcAdapter$Stub.smali     ← Binder 服务端桩
com/xiaomi/nfc/IMiNfcAdapter$Stub$Proxy.smali  ← Binder 客户端代理
com/xiaomi/nfc/IMiNfcAdapter$Default.smali  ← 默认空实现（修复点）
com/xiaomi/nfc/MiNfcAdapter.smali           ← 对外封装
com/xiaomi/nfc/MiNfcConstants.smali         ← 常量
```

### 2.2 根因

`IMiNfcAdapter` 是 AIDL 生成的接口，包含 29 个方法：

```java
int     getSeRouting()
boolean setSeRouting(int seID)
byte[]  getNfccDieid()
int     setConfig(String aid)
int     getDiscoveryTech(int nfcMode)
boolean setDiscoveryTech(int nfcMode, int techMask)
String  getChipId()
String  getFwVersion()
int     extSmartcardApi(int property)
int     getVersion()
int     getFeatureVersion(String featureID)
boolean setCustomRFConfigByIndex(byte[] aid, int cusRfIndex)
int     getCustomRFConfig()
void    saveCustomRFConfigResult(byte[] aid, int cusRfIndex)
boolean setCustomRFConfig(byte[] aid)
boolean startWaitTransmit(String localUrl, int timeout, int targetType)
void    cancelWaitTransmit()
boolean saveLocalUrl(String localUrl)
void    deleteLocalUrl()
boolean startMtaIntent(int timeout)      ← 关键
void    cancelMtaIntent()                ← 关键
int     activateSeInterface()
int     deactivateSeInterface()
void    stopPoll(int mode)
void    startPoll()
boolean enableReaderOnly()
boolean disableReaderOnly()
boolean enableCardOnly()
void    disableCardOnly()
```

**`IMiNfcAdapter$Default`** 是 AIDL 自动生成的「默认实现桩」。
凡是接口新增的方法，如果 `Default` 类里没有对应实现，
调用方（这里是移植过来的 `NfcService`）就会抛 `AbstractMethodError`。

移植 ROM 里，`NfcService` 是**新版**的（会调用 `startMtaIntent` / `cancelMtaIntent`），
但 `com.xiaomi.nfc.jar` 是**旧版**的（`Default` 类里没有这两个方法）。

→ 打开 NFC 时调用到缺失方法，抛 `AbstractMethodError`，NFC 服务崩溃。

### 2.3 修复方式

给 `IMiNfcAdapter$Default` 补上两个空实现。

**`cancelMtaIntent()`（原缺失）**

```smali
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

**`startMtaIntent(I)Z`（原缺失）**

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
```

`startMtaIntent` 返回 `false` 表示「MTA 触摸传输不可用」。

> **MTA = Mi Touch Assist**，小米的「手机碰一碰」功能
> （手机背面贴一下就能传文件/支付）。
> 移植 ROM 里没有对应的硬件通道，所以返回 false 是**正确行为**——
> 让上层优雅降级，而不是崩掉整个 NFC 服务。

### 2.4 模块实现

目录结构：

```
/data/adb/modules/nfc_mta_fix/
├── module.prop
├── post-fs-data.sh
└── system_ext/
    └── framework/
        └── com.xiaomi.nfc.jar     ← 修补后的 jar（9276 字节）
```

`module.prop`：

```properties
id=nfc_mta_fix
name=Mi NFC MTA Fix
version=v1.0
versionCode=1
author=doubao
description=Add default impl for IMiNfcAdapter.startMtaIntent/cancelMtaIntent to stop AbstractMethodError in ported NfcService
```

`post-fs-data.sh`：

```sh
#!/system/bin/sh
MODDIR=${0%/*}
SRC="$MODDIR/system_ext/framework/com.xiaomi.nfc.jar"
DST="/system_ext/framework/com.xiaomi.nfc.jar"
# Magisk 若未自动覆盖该文件，则手动 bind（大小不一致即视为未覆盖）
if [ "$(stat -c %s "$DST" 2>/dev/null)" != "$(stat -c %s "$SRC" 2>/dev/null)" ]; then
  mount -o bind "$SRC" "$DST"
fi
```

**要点：**
- Magisk 的 overlay 机制正常情况下会自动用 `system_ext/` 下的文件覆盖系统文件
- 但 `com.xiaomi.nfc.jar` 处于 `/system_ext/framework/`，
  某些 ROM 上 overlay 不生效，所以要**手动 bind mount** 兜底
- 判断依据是**文件大小比对**：大小不同 = 没覆盖成功 = 执行 bind

---

## 三、问题②：NFC 一键修复标志卡死

### 3.1 根因

属性 `nfc.fw.dnld_force` 是「强制下载 NFC 固件」的标志位。

移植 ROM 上，某次固件下载失败后这个标志被置成 `1` 且**再也没被清掉**。
结果「NFC 一键修复」功能每次检查都认为「固件还在下载中」，
永远返回失败，拿不到真实状态。

### 3.2 模块实现

目录结构：

```
/data/adb/modules/nfc_repair_watch/
├── module.prop
├── service.sh
└── watch.sh
```

`module.prop`：

```properties
id=nfc_repair_watch
name=NFC 一键修复标志清理
version=v1.0
versionCode=1
author=Dohn
description=清理 nfc.fw.dnld_force 残留标志，使移植 ROM 的 NFC 一键修复能返回真实结果
```

`service.sh`：

```sh
#!/system/bin/sh
MODDIR=${0%/*}
/system/bin/setsid /system/bin/sh "$MODDIR/watch.sh" >/dev/null 2>&1 &
```

`watch.sh`：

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

**要点：**
- `setsid` 让守护进程脱离当前会话，避免被 init 回收
- 每秒检查一次，发现 `dnld_force=1` 就重置为 `0`
- `resetprop -n` 的 `-n` 表示**不触发 property_change 回调**，
  避免某些监听者收到通知后重新触发下载
- 优先用 `/product/bin/resetprop`（Magisk 31 的路径），回退到 `/system/bin/resetprop`

---

## 四、复现步骤（换机照做）

### 前置条件

- 已 root（Magisk / KernelSU / APatch 均可）
- 已安装 apktool（用于反编译）、jdk
- `adb` 可用

### 步骤 A：确认故障

```bash
# 1. 查看 NFC 服务是否在跑
adb shell su -c 'ps -A | grep -i nfc'

# 2. 开 NFC 看是否崩
adb shell su -c 'logcat -c'
# （手机上手动打开 NFC）
adb shell su -c 'logcat -d | grep -iE "AbstractMethodError|MiNfcAdapter"'
```

若输出里有 `java.lang.AbstractMethodError: abstract method "..."`，命中问题①。

```bash
# 3. 查残留标志
adb shell getprop nfc.fw.dnld_force
# 输出 1 且长期不变 → 命中问题②
```

### 步骤 B：修问题①

```bash
# 1. 把系统 jar 拉下来
adb shell su -c 'cp /system_ext/framework/com.xiaomi.nfc.jar /data/local/tmp/'
adb pull /data/local/tmp/com.xiaomi.nfc.jar

# 2. 反编译
java -jar apktool.jar d com.xiaomi.nfc.jar -o nfc_src

# 3. 编辑 nfc_src/smali/com/xiaomi/nfc/IMiNfcAdapter$Default.smali
#    在末尾追加下面两个方法（完整 smali 见第二节 2.3）
```

追加内容：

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

```bash
# 4. 重新打包
java -jar apktool.jar b nfc_src -o com.xiaomi.nfc.patched.jar

# 5. 打成 Magisk 模块
mkdir -p nfc_mta_fix/system_ext/framework
cp com.xiaomi.nfc.patched.jar nfc_mta_fix/system_ext/framework/com.xiaomi.nfc.jar
```

`nfc_mta_fix/module.prop`：

```properties
id=nfc_mta_fix
name=Mi NFC MTA Fix
version=v1.0
versionCode=1
author=yourname
description=Add default impl for IMiNfcAdapter.startMtaIntent/cancelMtaIntent
```

`nfc_mta_fix/post-fs-data.sh`：

```sh
#!/system/bin/sh
MODDIR=${0%/*}
SRC="$MODDIR/system_ext/framework/com.xiaomi.nfc.jar"
DST="/system_ext/framework/com.xiaomi.nfc.jar"
if [ "$(stat -c %s "$DST" 2>/dev/null)" != "$(stat -c %s "$SRC" 2>/dev/null)" ]; then
  mount -o bind "$SRC" "$DST"
fi
```

```bash
# 6. 安装模块
zip -r nfc_mta_fix.zip nfc_mta_fix/
adb push nfc_mta_fix.zip /sdcard/
# 手机上用 Magisk App「从本地安装」
# 或命令行：
adb shell su -c 'magisk --install-module /sdcard/nfc_mta_fix.zip'
adb reboot
```

### 步骤 C：修问题②

```bash
mkdir -p nfc_repair_watch
```

`nfc_repair_watch/module.prop`：

```properties
id=nfc_repair_watch
name=NFC 一键修复标志清理
version=v1.0
versionCode=1
author=yourname
description=清理 nfc.fw.dnld_force 残留标志
```

`nfc_repair_watch/service.sh`：

```sh
#!/system/bin/sh
MODDIR=${0%/*}
/system/bin/setsid /system/bin/sh "$MODDIR/watch.sh" >/dev/null 2>&1 &
```

`nfc_repair_watch/watch.sh`：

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

```bash
chmod 755 nfc_repair_watch/service.sh nfc_repair_watch/watch.sh
zip -r nfc_repair_watch.zip nfc_repair_watch/
adb push nfc_repair_watch.zip /sdcard/
adb shell su -c 'magisk --install-module /sdcard/nfc_repair_watch.zip'
adb reboot
```

### 步骤 D：验证

```bash
# 1. 确认 overlay 生效（文件大小应等于模块里的 jar）
adb shell su -c 'ls -la /system_ext/framework/com.xiaomi.nfc.jar'

# 2. 确认 bind mount 挂上了
adb shell su -c 'mount | grep xiaomi.nfc'
# 应看到：... on /system_ext/framework/com.xiaomi.nfc.jar type f2fs ...

# 3. 确认无 AbstractMethodError
adb shell su -c 'logcat -d | grep -c AbstractMethodError'
# 应为 0

# 4. 确认标志位正常
adb shell getprop nfc.fw.dnld_force
# 应该是 0 或空

# 5. NFC 服务状态
adb shell su -c 'dumpsys nfc | head -5'
# mState 应能正常 on/off
```

---

## 五、当前设备实测状态（2026-11-30）

```
[✓] nfc_mta_fix      启用中，jar 已 bind mount
    mount 输出：/dev/block/sda35 on /system_ext/framework/com.xiaomi.nfc.jar type f2fs
[✓] nfc_repair_watch 启用中
[✓] NFC 服务进程正常
    vendor.nxp.hardware.nfc@2.0-service  (PID 1294)
    com.android.nfc                      (PID 6672)
[✓] 无 AbstractMethodError
[✓] vendor.qti.nfc.fwver = 01.10.55
```

**注意**：`/system_ext/framework/com.xiaomi.nfc.jar` 的修改时间是 `2026-11-22 13:43`，
与其他系统文件（`2009-01-01`）明显不同 —— 这就是 bind mount 覆盖的痕迹。

---

## 六、附：完整类清单

修补后的 jar 内共 9 个 smali 文件：

```
com/xiaomi/nfc/IMiNfcAdapter.smali              接口定义（29 个方法）
com/xiaomi/nfc/IMiNfcAdapter$Stub.smali         Binder 服务端
com/xiaomi/nfc/IMiNfcAdapter$Stub$Proxy.smali   Binder 客户端
com/xiaomi/nfc/IMiNfcAdapter$Default.smali      ★ 空实现桩（本次修改）
com/xiaomi/nfc/MiNfcAdapter.smali               对外封装
com/xiaomi/nfc/MiNfcAdapter$1.smali             匿名类
com/xiaomi/nfc/MiNfcAdapter$DiscoveryParams.smali
com/xiaomi/nfc/MiNfcAdapter$SynchronousExecutor.smali
com/xiaomi/nfc/MiNfcConstants.smali             常量定义
```

关键常量（`MiNfcConstants`）：

```
FEATURE_NXP_MW, FEATURE_RF_AUTO, FEATURE_CARD_ONLY, FEATURE_READER_ONLY
MITOUCH_STATE_ON, MITOUCH_STATE_OFF
MITOUCH_TARGET_TYPE_MI, MITOUCH_TARGET_TYPE_IOS, MITOUCH_TARGET_TYPE_ALL
MITOUCH_ERROR_GENERIC, MITOUCH_ERROR_TIMEOUT
MITOUCH_TRANSMIT_SUCESSFUL_DONE, MITOUCH_TRANSMIT_FAILED_DONE
EMULATOR_MODE, ESE_TERMINAL, MASK_ACTIVE, MASK_ALL
```

---

## 七、适用范围

这套修复**不是通用的**，只适用于：

- 小米/Redmi 设备刷了**移植 ROM**
- NFC 框架层调用方（`NfcService`）比 `com.xiaomi.nfc.jar` 新
- 具体表现为 `AbstractMethodError` 指向 `IMiNfcAdapter` 的缺失方法

**如果是原生小米 ROM，不需要这两个模块。**

如果是其他品牌设备，路径和类名完全不同：
- 华为：`com.huawei.nfc` 系列
- OPPO/vivo：各自的 NFC framework
- MTK 平台：`com.mediatek.nfc`

核心思路可复用：**AIDL 接口新增方法 → 老版本 `Default` 桩缺实现 → 补空实现**。
