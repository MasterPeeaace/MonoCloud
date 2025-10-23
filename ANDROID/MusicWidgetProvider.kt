package com.masterpeaace.monocloud

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import okhttp3.*
import java.io.IOException

class MusicWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    companion object {
        fun updateAppWidget(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int) {
            val views = RemoteViews(context.packageName, R.layout.widget_layout)

            // Set up play/pause button
            val playPauseIntent = Intent(context, MusicWidgetProvider::class.java).apply {
                action = "ACTION_PLAY_PAUSE"
            }
            val playPausePendingIntent = PendingIntent.getBroadcast(
                context, 0, playPauseIntent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_play_pause, playPausePendingIntent)

            // Set up next track button
            val nextIntent = Intent(context, MusicWidgetProvider::class.java).apply {
                action = "ACTION_NEXT"
            }
            val nextPendingIntent = PendingIntent.getBroadcast(
                context, 0, nextIntent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_next, nextPendingIntent)

            // Placeholder: Fetch current song and lyrics
            views.setTextViewText(R.id.widget_song_title, "Sample Song")
            views.setTextViewText(R.id.widget_lyrics, "Sample lyrics...")

            // Update widget
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        when (intent.action) {
            "ACTION_PLAY_PAUSE" -> {
                // TODO: Toggle play/pause via SoundCloud API
                val views = RemoteViews(context.packageName, R.layout.widget_layout)
                views.setTextViewText(R.id.widget_play_pause, if (isPlaying()) "Pause" else "Play")
                AppWidgetManager.getInstance(context).updateAppWidget(
                    AppWidgetManager.getInstance(context).allAppWidgetIds, views
                )
            }
            "ACTION_NEXT" -> {
                // TODO: Skip to next track via SoundCloud API
                fetchLyrics(context, "next_song_title") // Placeholder
            }
        }
    }

    private fun isPlaying(): Boolean {
        // TODO: Check SoundCloud playback state
        return false
    }

    private fun fetchLyrics(context: Context, songTitle: String) {
        // Placeholder: Use Musixmatch API
        val client = OkHttpClient()
        val request = Request.Builder()
            .url("https://api.musixmatch.com/ws/1.1/matcher.lyrics.get?apikey=YOUR_API_KEY&q_track=$songTitle")
            .build()

        client.newCall(request).enqueue(object : Callback {
            override fun onFailure(call: Call, e: IOException) {
                // Handle error
            }

            override fun onResponse(call: Call, response: Response) {
                val lyrics = response.body?.string() ?: "Lyrics not found"
                val views = RemoteViews(context.packageName, R.layout.widget_layout)
                views.setTextViewText(R.id.widget_lyrics, lyrics)
                AppWidgetManager.getInstance(context).updateAppWidget(
                    AppWidgetManager.getInstance(context).allAppWidgetIds, views
                )
            }
        })
    }
}