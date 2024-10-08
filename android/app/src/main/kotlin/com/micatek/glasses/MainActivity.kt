package com.micatek.glasses

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity: FlutterActivity() {
    private val FLAVOR_CHANNEL = "com.hifive.flavor/app_flavor_config"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        GeneratedPluginRegistrant.registerWith(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, FLAVOR_CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getCurrentFlavor") {
                    result.success(BuildConfig.FLAVOR)
                } else {
                    result.notImplemented()
                }
            }
    }
}
