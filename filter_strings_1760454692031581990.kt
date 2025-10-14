/**
 * Фильтрует список строк, возвращая только те, которые содержат указанный [filter].
 *
 * @param inputList Список строк для фильтрации.
 * @param filter Строка-фильтр.
 * @return Отфильтрованный список строк.
 */
fun filterStrings(inputList: List<String>, filter: String): List<String> {
    return inputList.filter { it.contains(filter, ignoreCase = true) }
}

// Пример использования
fun main() {
    val strings = listOf("яблоко", "банан", "апельсин", "абрикос", "кокос")
    val filtered = filterStrings(strings, "аб")
    println(filtered) // Выведет: [абрикос]
}