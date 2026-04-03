package com.example.movies_feature

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import androidx.appcompat.app.AppCompatActivity
import io.flutter.embedding.android.FlutterActivity

class HomeActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val button = Button(this)
        button.text = "Open Flutter"

        setContentView(button)

        button.setOnClickListener {
            val intent = FlutterActivity.createDefaultIntent(this)
            startActivity(intent)
        }
    }
}