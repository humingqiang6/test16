import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import kotlin.random.Random

fun main() = runBlocking {
    val client = HttpClient()

    try {
        val response: HttpResponse = client.get("https://httpbin.org/get") {
            headers.append("User-Agent", "Ktor Client")
        }

        val responseBody = response.bodyAsText()
        println(responseBody)

        // Generate a random filename
        val randomFileName = "request_output_${Random.nextInt(1000, 9999)}.kt"
        val file = java.io.File(randomFileName)
        file.writeText(responseBody)

        println("Response saved to: $randomFileName")

    } catch (e: Exception) {
        e.printStackTrace()
    } finally {
        client.close()
    }
}