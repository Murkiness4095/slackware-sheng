config() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ ! -r $OLD ]; then
    mv $NEW $OLD
  elif [ "$(cat $OLD | md5sum)" = "$(cat $NEW | md5sum)" ]; then
    rm $NEW
  fi
}

# rc.local fragment is appended, not overwritten: admins own rc.local.
if ! grep -q '^# Sheng board bring-up' etc/rc.d/rc.local 2>/dev/null; then
  cat usr/share/sheng/rc.local.sheng >> etc/rc.d/rc.local
fi
rm -f usr/share/sheng/rc.local.sheng

chmod 755 etc/rc.d/rc.sheng-services usr/bin/sheng-boot usr/bin/sheng-update usr/bin/sheng-reboot

# Start board services early in multi-user mode.
chmod 755 etc/rc.d/rc.local

# Targeted reboot hook: rc.6 runs this just before its final reboot
# syscall, turning a pending `sheng-reboot bootloader|recovery` into a
# RESTART2 reboot with the target string.
if ! grep -q '^# Sheng targeted reboot' etc/rc.d/rc.6 2>/dev/null; then
  sed -i 's|^if \[ "\$shutdown_command" = "reboot" \]; then$|# Sheng targeted reboot (bootloader/recovery)\nif [ -r /run/sheng-reboot/target ]; then\n  read -r sheng_target < /run/sheng-reboot/target\n  case "$sheng_target" in\n    bootloader|recovery)\n      /usr/libexec/sheng-restart2 "$sheng_target"\n      ;;\n  esac\nfi\n\nif [ "$shutdown_command" = "reboot" ]; then|' etc/rc.d/rc.6
fi

