package com.abdussamad.sakinah

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews

class SakinahWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val title = prefs.getString(KEY_TITLE, "DUA OF THE DAY") ?: "DUA OF THE DAY"
        val arabic = prefs.getString(
            KEY_ARABIC,
            "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً"
        ) ?: ""
        val translation = prefs.getString(
            KEY_TRANSLATION,
            "Our Lord, give us good in this world and good in the Hereafter."
        ) ?: ""
        val reference = prefs.getString(KEY_REFERENCE, "Surah Al-Baqarah 2:201") ?: ""

        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.sakinah_widget).apply {
                setTextViewText(R.id.widget_title, title.uppercase())
                setTextViewText(R.id.widget_arabic, arabic)
                setTextViewText(R.id.widget_translation, translation)
                setTextViewText(R.id.widget_reference, reference)

                val launchIntent = Intent(context, MainActivity::class.java).apply {
                    flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
                }
                val pendingIntent = PendingIntent.getActivity(
                    context,
                    0,
                    launchIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
                )
                setOnClickPendingIntent(R.id.widget_root, pendingIntent)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }

    companion object {
        const val PREFS_NAME = "sakinah_widget"
        const val KEY_TITLE = "title"
        const val KEY_ARABIC = "arabic"
        const val KEY_TRANSLATION = "translation"
        const val KEY_REFERENCE = "reference"
    }
}
