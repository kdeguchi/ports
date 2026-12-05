--- hazkey-server/hazkey-community-migrate.sh.orig	2026-11-28 02:42:15 UTC
+++ hazkey-server/hazkey-community-migrate.sh
@@ -98,7 +98,7 @@ is_community_server() {
 is_community_server() {
     status_file="/proc/$1/status"
     [ -r "$status_file" ] || return 1
-    proc_uid=$(awk '/^Uid:/ { print $2; exit }' "$status_file" 2>/dev/null) || return 1
+    proc_uid=$(awk ' { print $12; exit }' "$status_file" 2>/dev/null) || return 1
     [ "$proc_uid" = "$UID_NUM" ] || return 1
     proc_argv0=$(tr '\000' '\n' < "/proc/$1/cmdline" 2>/dev/null | head -n 1) || return 1
     case "$proc_argv0" in
@@ -313,7 +313,7 @@ Next steps:
 cat <<'EOF'
 
 Next steps:
-  * Fcitx 5: restart Fcitx 5 (systemctl --user restart fcitx5.service), then add
-    "Hazkey-Community" in fcitx5-configtool (the upstream "Hazkey" entry is separate).
+  * Fcitx 5: restart Fcitx 5, then add "Hazkey-Community" in fcitx5-configtool
+    (the upstream "Hazkey" entry is separate).
   * IBus: run "ibus restart", then add "Hazkey-Community" in your input source settings.
 EOF
