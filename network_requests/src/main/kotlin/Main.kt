import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import kotlin.io.path.createTempFile

fun main() = runBlocking {
    val client = HttpClient()

    try {
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/get")
        val responseBody = response.bodyAsText()
        println("请求成功，状态码: ${response.status}")

        // 生成随机文件名
        val tempFile = createTempFile(suffix = ".kt")
        val randomFileName = tempFile.toFile()

        // 将响应内容写入临时文件
        randomFileName.writeText("// 网络请求响应结果\n$responseBody")
        println("响应内容已保存到随机命名的文件: ${randomFileName.absolutePath}")

    } catch (e: Exception) {
        println("请求失败: ${e.message}")
    } finally {
        client.close()
    }
}