package com.example.randomactivity

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // This activity doesn't require a layout, so we don't call setContentView.

        // Display a toast message.
        Toast.makeText(this, "Hello from a random activity!", Toast.LENGTH_SHORT).show()

        // Optionally, finish the activity immediately after showing the toast,
        // or keep it open by removing the finish() call.
        // finish()
    }
}