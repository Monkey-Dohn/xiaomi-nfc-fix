#!/system/bin/sh
MODDIR=${0%/*}
SRC="$MODDIR/system_ext/framework/com.xiaomi.nfc.jar"
DST="/system_ext/framework/com.xiaomi.nfc.jar"
# Magisk 若未自动覆盖该文件，则手动 bind（大小不一致即视为未覆盖）
if [ "$(stat -c %s "$DST" 2>/dev/null)" != "$(stat -c %s "$SRC" 2>/dev/null)" ]; then
  mount -o bind "$SRC" "$DST"
fi
