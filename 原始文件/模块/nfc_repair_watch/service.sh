#!/system/bin/sh
MODDIR=${0%/*}
/system/bin/setsid /system/bin/sh "$MODDIR/watch.sh" >/dev/null 2>&1 &
