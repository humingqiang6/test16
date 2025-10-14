package com.example.randomapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // The activity does not have a UI, it just shows a toast.
        Toast.makeText(this, "Hello from a randomly named Kotlin file!", Toast.LENGTH_LONG).show();
    }
}