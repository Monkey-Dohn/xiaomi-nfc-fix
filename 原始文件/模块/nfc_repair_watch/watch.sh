#!/system/bin/sh
RP=/product/bin/resetprop
[ -x "$RP" ] || RP=/system/bin/resetprop
while true; do
  if [ "$(getprop nfc.fw.dnld_force)" = "1" ]; then
    "$RP" -n nfc.fw.dnld_force 0
  fi
  sleep 1
done
