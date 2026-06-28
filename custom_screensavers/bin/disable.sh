#!/bin/sh
mntroot rw
if mount | grep -q "/usr/share/blanket/screensaver"; then
    umount /usr/share/blanket/screensaver
fi
lipc-set-prop com.lab126.blanket unload screensaver
lipc-set-prop com.lab126.blanket load screensaver
