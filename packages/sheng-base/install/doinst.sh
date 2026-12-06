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

# Targeted reboot: rc.6 runs rc.local_shutdown (Slackware's own local
# shutdown hook) after the services are down; the fragment there turns
# a pending `sheng-reboot bootloader|recovery` into a RESTART2 reboot
# with the target string. No rc.6 patching involved.
if ! grep -q '^# Sheng targeted reboot' etc/rc.d/rc.local_shutdown 2>/dev/null; then
  if [ ! -e etc/rc.d/rc.local_shutdown ]; then
    printf '#!/bin/sh\n' > etc/rc.d/rc.local_shutdown
  fi
  cat usr/share/sheng/rc.local_shutdown.sheng >> etc/rc.d/rc.local_shutdown
fi
rm -f usr/share/sheng/rc.local_shutdown.sheng
chmod 755 etc/rc.d/rc.local_shutdown

# Plain `sudo reboot bootloader|recovery` (gentoo-sheng's UX): the
# wrapper passes every other argument through to the real reboot, and
# sudoers puts /usr/local/sbin first on wheel's secure_path.
install -d usr/local/sbin
ln -sfn /usr/bin/sheng-reboot usr/local/sbin/reboot
chmod 440 etc/sudoers.d/90-sheng-reboot

