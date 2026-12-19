--- cmake/ConkyBuildOptions.cmake.orig	2026-12-12 18:55:57 UTC
+++ cmake/ConkyBuildOptions.cmake
@@ -111,7 +111,7 @@ option(BUILD_COLOUR_NAME_MAP "Include mappings of colo
 option(BUILD_COLOUR_NAME_MAP "Include mappings of colour name -> RGB (e.g. red -> ff0000)" true)
 
 # Some standard options
-set(SYSTEM_CONFIG_FILE "/etc/conky/conky.conf"
+set(SYSTEM_CONFIG_FILE "%%LOCALBASE%%/etc/conky/conky.conf"
   CACHE STRING "Default system-wide Conky configuration file")
 
 # LIB_INSTALL_DIR may be unset, relative to the prefix, or absolute.
