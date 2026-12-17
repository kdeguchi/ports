--- hazkey-server/llama.cpp/ggml/src/ggml-vulkan/vulkan-shaders/vulkan-shaders-gen.cpp.orig	2026-12-07 09:55:34 UTC
+++ hazkey-server/llama.cpp/ggml/src/ggml-vulkan/vulkan-shaders/vulkan-shaders-gen.cpp
@@ -357,7 +357,7 @@ compile_count_guard acquire_compile_slot() {
     }();
 
     std::unique_lock<std::mutex> guard(compile_count_mutex);
-    compile_count_cond.wait(guard, [N] { return compile_count < N; });
+    compile_count_cond.wait(guard, [] { return compile_count < N; });
     compile_count++;
     return compile_count_guard(&compile_count, &decrement_compile_count);
 }
