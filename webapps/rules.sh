#!/bin/sh
# Prints the web server rules of the package (conf/resource, web-config).
#   rules.sh <package name> dsm|www|dsm6
# dsm: DSM's own ports, which know the pages as /?launchApp=... and by the
# default address of each app (Control Panel > Login Portal > Applications).
# www: the ports 80 and 443, which know only those addresses.
# dsm6: DSM's own ports on DSM 6. A template there ("app-portal"), but without
# any placeholders. The ports 80 and 443 have no place for rules of packages.
#
# With a domain of its own for DSM (Login Portal), DSM loads both files into the
# same server. The web server refuses the same location twice, and then the
# package does not start. An exact one ("=") and one by prefix ("^~") may stand
# side by side, and "=" wins.
#
# The web server answers a file that only the pages of single apps load with
# standalone.js, which includes the original (ssi): nothing of DSM is copied or
# changed. If the package folder is missing, the original is served alone.
PKG="$1"
case "$2" in
  dsm) MATCH="=" ;;
  www) MATCH="^~" ;;
  dsm6) MATCH="=" ;;
  *) echo "usage: $0 <package name> dsm|www|dsm6" >&2; exit 2 ;;
esac

# file <path below the DSM web root> <address of a page>...
# An address that starts with "dsm:" exists only on DSM's own ports.
file() {
  path="$1"
  original="/.dsm-dark-mode/${path##*/}"
  shift
  for app in "$@"; do
    case "$app" in
      dsm:*) [ "$MATCH" = "=" ] || continue; app="${app#dsm:}" ;;
    esac
    cat <<CONF
location ${MATCH} ${app}${path} {
    ssi on;
    ssi_types application/javascript;
    ssi_silent_errors on;
    set \$dsm_dark_original ${original};
    alias /var/packages/${PKG}/target/web/standalone.js;
    error_page 403 404 = ${original};
}
CONF
  done
  cat <<CONF
location ${MATCH} ${original} {
    internal;
    alias /usr/syno/synoman${path};
}
CONF
}

if [ "$2" = dsm6 ]; then
  # DSM 6 has no file of its own for such pages, so the apps bring one. Their
  # login pages load none of these.
  file /webman/3rdparty/SynologyDrive-Drive/synodrive_common.js "" /drive
  file /webman/3rdparty/Calendar/synocalendar-common_utils.js "" /calendar
  file /webman/3rdparty/Contacts/pkg_entry.min.js "" /contacts
  file /webman/3rdparty/Spreadsheet/dist/init_preload.js /oo/r /drive/oo/r
  exit 0
fi

# DSM's file for pages that belong to a single app, also when signed out.
file /webman/login/dist/dsm.login-standalone.bundle.js dsm: /drive /calendar /photo
# Contacts and Chat get the same file as the desktop. Their own addresses are
# safe, they are used by nothing else; opened from DSM, Contacts has a file of
# its own.
file /webman/login/dist/dsm.login.bundle.js /contacts /chat
file /webman/3rdparty/Contacts/pkg_entry.min.js dsm:
# Note Station, whose pages get DSM's own files.
file /webman/3rdparty/NoteStation/notestation.js dsm: /note
# Documents of Synology Office.
file /webman/3rdparty/Spreadsheet/dist/init_preload.js dsm:/oo/r /drive/oo/r
