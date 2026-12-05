--- hazkey-server/Sources/hazkey-server/socketManager.swift.orig	2026-11-28 02:42:15 UTC
+++ hazkey-server/Sources/hazkey-server/socketManager.swift
@@ -170,7 +170,11 @@ class SocketManager {
         }
         unlink(socketPath)
 
+        #if os(FreeBSD)
+        serverFd = socket(AF_UNIX, SOCK_STREAM, 0)
+        #else
         serverFd = socket(AF_UNIX, Int32(SOCK_STREAM.rawValue | SOCK_CLOEXEC.rawValue), 0)
+        #endif
         guard serverFd != -1 else {
             throw SocketError.readFailed("Failed to create socket", errno)
         }
