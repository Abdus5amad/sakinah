package com.abdussamad.sakinah

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "com.abdussamad.sakinah/widget"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                if (call.method == "updateWidget") {
                    val title = call.argument<String>("title") ?: "Dua of the Day"
                    val arabic = call.argument<String>("arabic") ?: ""
                    val translation = call.argument<String>("translation") ?: ""
                    val reference = call.argument<String>("reference") ?: ""

                    val prefs = getSharedPreferences(
                        SakinahWidgetProvider.PREFS_NAME,
                        Context.MODE_PRIVATE
                    )
                    prefs.edit()
                        .putString(SakinahWidgetProvider.KEY_TITLE, title)
                        .putString(SakinahWidgetProvider.KEY_ARABIC, arabic)
                        .putString(SakinahWidgetProvider.KEY_TRANSLATION, translation)
                        .putString(SakinahWidgetProvider.KEY_REFERENCE, reference)
                        .apply()

                    val intent = Intent(this, SakinahWidgetProvider::class.java).apply {
                        action = AppWidgetManager.ACTION_APPWIDGET_UPDATE
                        val ids = AppWidgetManager.getInstance(applicationContext)
                            .getAppWidgetIds(
                                ComponentName(
                                    applicationContext,
                                    SakinahWidgetProvider::class.java
                                )
                            )
                        putExtra(AppWidgetManager.EXTRA_APPWIDGET_IDS, ids)
                    }
                    sendBroadcast(intent)
                    result.success(true)
                } else {
                    result.notImplemented()
                }
            }
    }
}
