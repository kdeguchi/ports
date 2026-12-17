--- hazkey-server/build_swift.cmake.orig	2026-11-28 02:42:15 UTC
+++ hazkey-server/build_swift.cmake
@@ -32,6 +32,14 @@ endif()
     list(APPEND SWIFT_COMMAND "-Xlinker" "-L${SWIFT_LINK_PATH}")
 endif()
 
+if(CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")
+    list(APPEND SWIFT_COMMAND "--skip-update")
+    list(APPEND SWIFT_COMMAND "-Xlinker" "-lexecinfo")
+    if(FREEBSD_CLANG_21_OR_GREATER)
+        list(APPEND SWIFT_COMMAND "-Xcc" "-D_WCHAR_H_CPLUSPLUS_98_CONFORMANCE_")
+    endif()
+endif()
+
 # 単独の単位読みを日本語数詞へ変換する修正を適用する前に、コンバータのチェックアウトを解決する
 execute_process(
     COMMAND "${SWIFT_EXECUTABLE}" package resolve
