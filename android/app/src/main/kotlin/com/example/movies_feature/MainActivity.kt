package com.example.movies_feature

import android.content.Intent
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {


private val channel = "movie_channel"

override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
}

override fun onResume() {
    super.onResume()
    println("Flutter resumed")

    // ✅ Fix blank screen after returning
    window.decorView.post {
        window.decorView.invalidate()
    }
}

override fun onNewIntent(intent: Intent) {
    super.onNewIntent(intent)
    setIntent(intent)
}

override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)

    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel)
        .setMethodCallHandler { call, result ->

            if (call.method == "selected_movie") {

                val data = call.arguments as? Map<*, *>
                val title = data?.get("title") as? String

                if (title.isNullOrEmpty()) {
                    result.error("INVALID_DATA", "Title is null", null)
                    return@setMethodCallHandler
                }

                // ✅ Delay to prevent white flash
                Handler(Looper.getMainLooper()).postDelayed({

                    val intent = Intent(this, TrailerActivity::class.java)
                    intent.putExtra("title", title)


                    startActivity(intent)

                    // ✅ Smooth animation (optional but nice)
                    overridePendingTransition(
                        android.R.anim.fade_in,
                        android.R.anim.fade_out
                    )

                }, 100)

                result.success("Opened trailer")

            } else {
                result.notImplemented()
            }
        }
}

}
