#!/usr/bin/env kotlin

import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 使用Kotlin协程发起网络请求
suspend fun makeNetworkRequest(): String {
    // 使用Java的内置网络功能发起请求
    return withContext(Dispatchers.IO) {
        try {
            val url = URL("https://httpbin.org/get")
            val connection = url.openConnection()
            connection.connect()
            connection.getInputStream().bufferedReader().readText()
        } catch (e: Exception) {
            "网络请求失败: ${e.message}"
        }
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val number = random.nextInt(10000)
    val timestamp = System.currentTimeMillis()
    return "RandomNetworkRequest_${timestamp}_$number.$extension"
}

// 将内容保存到文件
fun saveToFile(content: String, fileName: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已保存到: ${file.absolutePath}")
}

// 主函数
fun main() = runBlocking {
    println("开始发起网络请求...")
    
    // 发起网络请求
    val response = withTimeout(10000) { // 设置10秒超时
        makeNetworkRequest()
    }
    
    println("收到响应: ${response.take(200)}...") // 只打印前200个字符
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 准备要保存的内容 - 包含完整的Kotlin协程代码
    val fileContent = """import kotlinx.coroutines.*
import java.io.File
import java.net.URL
import java.util.*

// 这个文件是通过Kotlin协程生成的
// 网络请求响应内容:
val networkResponse = """ + "\"\"\"" + """
$response
""" + "\"\"\"" + """

fun main() = runBlocking {
    println("网络请求响应:")
    println(networkResponse)
    
    // 这里可以添加更多的协程操作
    delay(500) // 短暂延迟
    println("处理完成")
}
"""
    
    // 保存到随机命名的.kt文件
    saveToFile(fileContent, randomFileName)
    
    println("任务完成！")
}

// 执行主函数
main()