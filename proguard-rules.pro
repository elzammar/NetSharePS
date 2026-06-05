# NetSharePS ProGuard Rules

# Keep JavaScript Bridge methods
-keepclassmembers class com.netshareps.app.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}

# Keep HotspotManager
-keep class com.netshareps.app.HotspotManager { *; }
-keep class com.netshareps.app.HotspotService { *; }

# Keep WifiManager callback classes
-keep class android.net.wifi.WifiManager$LocalOnlyHotspotCallback { *; }
-keep class android.net.wifi.WifiManager$LocalOnlyHotspotReservation { *; }

# Keep Kotlin coroutines
-keepnames class kotlinx.coroutines.internal.MainDispatcherFactory {}
-keepnames class kotlinx.coroutines.CoroutineExceptionHandler {}

# General Android rules
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
