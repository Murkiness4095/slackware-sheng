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

chmod 755 etc/rc.d/rc.sheng-services usr/bin/sheng-boot usr/bin/sheng-update

# Start board services early in multi-user mode.
chmod 755 etc/rc.d/rc.local

