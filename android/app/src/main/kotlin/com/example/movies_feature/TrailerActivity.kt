package com.example.movies_feature

import android.os.Bundle
import android.webkit.WebView
import androidx.appcompat.app.AppCompatActivity

class TrailerActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val title = intent.getStringExtra("title")

        val webView = WebView(this)
        setContentView(webView)

        webView.settings.javaScriptEnabled = true
        webView.loadUrl("https://www.youtube.com/results?search_query=$title+trailer")
    }
}