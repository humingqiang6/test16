/**
 * Фильтрует список строк, оставляя только те, длина которых больше 5 символов.
 * @param inputList Список строк для фильтрации.
 * @return Отфильтрованный список строк.
 */
fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.length > 5 }
}

// Пример использования
fun main() {
    val strings = listOf("a", "hello", "world!", "Kotlin", "is", "awesome")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [world!, awesome]
}