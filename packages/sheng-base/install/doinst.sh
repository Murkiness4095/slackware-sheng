# Migrate only unmodified fragments installed by the previous package.
remove_old_fragment() (
  file=$1 pattern=$2 lines=$3 digest=$4
  [ -f "$file" ] && [ ! -L "$file" ] || exit 0
  start=$(grep -n "$pattern" "$file" | cut -d: -f1)
  case $start in ''|*[!0-9]*) exit 0 ;; esac
  end=$((start + lines - 1))
  actual=$(sed -n "${start},${end}p" "$file" | sha256sum)
  [ "${actual%% *}" = "$digest" ] || exit 0
  sed -i "${start},${end}d" "$file"
)

remove_old_fragment etc/rc.d/rc.local '^# Sheng board bring-up under SysVinit' 21 \
  fb800a5a617432e7167676b1e7c7ea3ea224c7215d1d9b40a6c6a234bc8ec02f
remove_old_fragment etc/rc.d/rc.local_shutdown '^# Sheng targeted reboot (bootloader/recovery)' 17 \
  10f5da985ab9f5886c4143f4507b3ba5cc74f2ad2815b2478264d3c442b1c349

append_hook() {
  [ ! -L "$1" ] || return 0
  if [ -r "$2" ] && ! grep -Fqx "$3" "$1" 2>/dev/null; then
    if [ ! -e "$1" ]; then
      printf '#!/bin/sh\n' > "$1" || return
    fi
    printf '\n' >> "$1" && cat "$2" >> "$1" && chmod 755 "$1"
  fi
}

append_hook etc/rc.d/rc.local usr/share/sheng/rc.local.sheng '# Sheng board startup'
append_hook etc/rc.d/rc.local_shutdown usr/share/sheng/rc.local_shutdown.sheng '# Sheng board shutdown'
append_hook etc/rc.d/rc.modules.local usr/share/sheng/rc.modules.local.sheng '# Sheng early hardware initialization'
rm -f usr/share/sheng/rc.local.sheng usr/share/sheng/rc.local_shutdown.sheng usr/share/sheng/rc.modules.local.sheng

chmod 755 etc/rc.d/rc.sheng-services etc/rc.d/rc.sheng-powerd usr/local/sbin/sheng-powerd usr/bin/sheng-boot usr/bin/sheng-reboot usr/sbin/sheng-update

# Insert only in the final reboot branch, after stock filesystem teardown.
patch_rc6() (
  rc=etc/rc.d/rc.6
  [ -f "$rc" ] && [ ! -L "$rc" ] || exit 1
  grep -Fqx '  # Sheng late targeted reboot' "$rc" && exit 0
  tmp=$(mktemp "$rc.sheng.XXXXXXXX") || exit 1
  trap 'rm -f "$tmp"' EXIT
  cp -p -- "$rc" "$tmp" || exit 1
  awk '
    previous == "# Now poweroff or reboot." && $0 == "if [ \"$shutdown_command\" = \"reboot\" ]; then" {
      print
      print "  # Sheng late targeted reboot"
      print "  if [ -z \"$container\" ] && [ -x /usr/libexec/sheng-restart2 ] &&"
      print "      [ -r /run/sheng-reboot/target ] && read -r sheng_target < /run/sheng-reboot/target; then"
      print "    rm -f /run/sheng-reboot/target"
      print "    rmdir /run/sheng-reboot"
      print "    case \"$sheng_target\" in"
      print "      bootloader|recovery)"
      print "        /usr/libexec/sheng-restart2 \"$sheng_target\""
      print "        echo \"sheng-reboot: targeted reboot failed; continuing with stock reboot.\" >&2"
      print "        ;;"
      print "    esac"
      print "  fi"
      matches++
      next
    }
    { print; previous = $0 }
    END { if (matches != 1) exit 1 }
  ' "$rc" > "$tmp" && sh -n "$tmp" && mv -f -- "$tmp" "$rc"
)
if ! patch_rc6; then
  echo 'sheng-base: unrecognized rc.6; targeted reboot is unavailable.' >&2
fi

# Plain `sudo reboot bootloader|recovery` (gentoo-sheng's UX): the
# wrapper passes every other argument through to the real reboot, and
# sudoers puts /usr/local/sbin first on wheel's secure_path.
install -d usr/local/sbin
ln -sfn /usr/bin/sheng-reboot usr/local/sbin/reboot
chmod 440 etc/sudoers.d/90-sheng-reboot

