--- hazkey-frontend-common/hazkey_server_connector.cpp.orig	2026-12-07 10:36:27 UTC
+++ hazkey-frontend-common/hazkey_server_connector.cpp
@@ -33,6 +33,8 @@
 #include "config.pb.h"
 #include "hazkey_utf8.h"
 
+#include <sys/ucred.h>
+
 // 通信層のログは注入されたフロントエンドのログ出力先へ送る
 // 既定の出力先は何も行わず、ストリーム形式は従来のFCITXマクロと同じ
 #define HAZKEY_LOG_DEBUG() \
@@ -373,13 +375,13 @@ bool peerUidMatches(int fd) {
 
 /** @brief 接続先ソケットの所有者UIDが現在のユーザかを検証する */
 bool peerUidMatches(int fd) {
-    struct ucred credentials {};
+    struct xucred credentials {};
     socklen_t length = sizeof(credentials);
-    if (getsockopt(fd, SOL_SOCKET, SO_PEERCRED, &credentials, &length) != 0) {
+    if (getsockopt(fd, SOL_LOCAL, LOCAL_PEERCRED, &credentials, &length) != 0) {
         HAZKEY_LOG_ERROR() << "Failed to read server peer credentials";
         return false;
     }
-    if (length != sizeof(credentials) || credentials.uid != getuid()) {
+    if (length != sizeof(credentials) || credentials.cr_uid != getuid()) {
         HAZKEY_LOG_ERROR() << "Rejected server with unexpected peer credentials";
         return false;
     }
