# Keep all MediaPipe Task API classes and their fields
-keep class com.google.mediapipe.** { *; }

-keep interface com.google.mediapipe.** { *; }
-keep enum com.google.mediapipe.** { *; }

# Keep all protobuf fields used by MediaPipe
-keep class com.google.protobuf.** { *; }

# Keep any model-generated classes (if you use codegen or custom models)
-keep class w5.** { *; }  # Replace w5 with actual package if different

#-keep class * implements com.google.mediapipe.tasks.components.models.ModelResource { *; }

-keep class m4.u { *; }
-keepclassmembers class m4.u { *; }