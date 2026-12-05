--- hazkey-settings/serverconnector.cpp.orig	2026-11-28 02:42:15 UTC
+++ hazkey-settings/serverconnector.cpp
@@ -33,6 +33,8 @@
 #include "qdir.h"
 #include "qlogging.h"
 
+#include <sys/ucred.h>
+
 /**
  * @brief ServerConnectorのソケット操作を直列化する内部ミューテックス
  * @internal 翻訳単位内の実装詳細
@@ -63,13 +65,13 @@ bool peerIsCurrentUser(int sock) {
  * @brief 接続済みソケットの相手プロセスが同一ユーザであることを確認する
  */
 bool peerIsCurrentUser(int sock) {
-    struct ucred cred{};
+    struct xucred cred{};
     socklen_t len = sizeof(cred);
-    if (getsockopt(sock, SOL_SOCKET, SO_PEERCRED, &cred, &len) != 0 ||
+    if (getsockopt(sock, SOL_LOCAL, LOCAL_PEERCRED, &cred, &len) != 0 ||
         len != sizeof(cred)) {
         return false;
     }
-    return cred.uid == getuid();
+    return cred.cr_uid == getuid();
 }
 
 /** @brief 送受信の絶対期限を表す単調時計の時刻 */
