config() {
  NEW="$1"
  OLD="$(dirname $NEW)/$(basename $NEW .new)"
  if [ ! -r $OLD ]; then
    mv $NEW $OLD
  elif [ "$(cat $OLD | md5sum)" = "$(cat $NEW | md5sum)" ]; then
    rm $NEW
  fi
}

# The image build assembles extlinux.conf itself; on-device upgrades go
# through sheng-boot so the previous kernel stays bootable.
if [ -x /usr/bin/sheng-boot ] && [ ! -e /usr/share/sheng/image-build ]; then
  /usr/bin/sheng-boot install
fi
