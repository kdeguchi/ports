--- hazkey-server/Sources/CHazkeyLinux/linux.c.orig	2026-11-28 02:42:15 UTC
+++ hazkey-server/Sources/CHazkeyLinux/linux.c
@@ -9,6 +9,9 @@
 #include <sys/syscall.h>
 #include <sys/wait.h>
 
+#include <sys/un.h>
+#include <sys/ucred.h>
+
 extern char **environ;
 
 /**
@@ -33,11 +36,11 @@ int hazkey_peer_uid(int fd, uid_t *uid) {
 }
 
 int hazkey_peer_uid(int fd, uid_t *uid) {
-    struct ucred peer;
+    struct xucred peer;
     socklen_t size = sizeof(peer);
-    if (getsockopt(fd, SOL_SOCKET, SO_PEERCRED, &peer, &size) != 0) return -1;
+    if (getsockopt(fd, SOL_LOCAL, LOCAL_PEERCRED, &peer, &size) != 0) return -1;
     if (size != sizeof(peer)) { errno = EINVAL; return -1; }
-    *uid = peer.uid;
+    *uid = peer.cr_uid;
     return 0;
 }
 
