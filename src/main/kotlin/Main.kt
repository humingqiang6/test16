import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

val client = HttpClient(CIO) {
    install(HttpTimeout) {
        requestTimeoutMillis = 30000
        connectTimeoutMillis = 30000
        socketTimeoutMillis = 30000
    }
}

suspend fun fetchData(): String {
    return try {
        val response: HttpResponse = client.get("https://httpbin.org/json")
        response.bodyAsText()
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

fun main() = runBlocking {
    println("Starting network request with Kotlin Coroutines...")
    
    val data = fetchData()
    println("Received data: $data")
    
    val fileName = saveToFile(data)
    println("File saved as: $fileName")
    
    client.close()
}