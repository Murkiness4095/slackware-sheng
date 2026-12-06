# installpkg --root runs this from the target directory, not in a chroot.
if [ -e usr/share/sheng/image-build ]; then
  exit 0
fi
if [ "${ROOT:-/}" != / ] || ! [ . -ef / ]; then
  printf '%s\n' 'linux-sheng: run /usr/bin/sheng-boot install inside the target root before booting it.' >&2
  exit 0
fi
if [ ! -x usr/bin/sheng-boot ]; then
  printf '%s\n' 'linux-sheng: install sheng-base, then run sheng-boot install before rebooting.' >&2
  exit 1
fi
if ./usr/bin/sheng-boot install; then
  exit 0
else
  status=$?
  # pkgtools does not propagate the doinst status to its caller.
  printf '%s\n' 'linux-sheng: boot setup failed. Fix the error and run sheng-boot install before rebooting.' >&2
  exit "$status"
fi
