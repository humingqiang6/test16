#!/usr/bin/env kotlin

import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用Java内置功能发起网络请求
suspend fun makeNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val url = URL("https://httpbin.org/json")
        val connection = url.openConnection()
        connection.connectTimeout = 5000
        connection.readTimeout = 5000
        
        val response = connection.getInputStream().bufferedReader().readText()
        response
    } catch (e: Exception) {
        "Error: ${e.message}"
    }
}

fun saveToFile(content: String): String {
    val fileName = "random_${UUID.randomUUID()}.kt"
    val file = File(fileName)
    file.writeText(content)
    println("Data saved to file: $fileName")
    return fileName
}

runBlocking {
    println("Starting network request with Kotlin Coroutines...")
    
    val data = makeNetworkRequest()
    println("Received data: $data")
    
    val fileName = saveToFile(data)
    println("File saved as: $fileName")
}