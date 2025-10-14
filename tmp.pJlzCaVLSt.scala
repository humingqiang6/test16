object SumList {
    // Функция для суммирования списка чисел
    def sum(numbers: List[Int]): Int = {
        numbers.foldLeft(0)(_ + _)
    }

    // Альтернативная реализация с рекурсией
    def sumRecursive(numbers: List[Int]): Int = numbers match {
        case Nil => 0
        case head :: tail => head + sumRecursive(tail)
    }

    // Пример использования (закомментирован, так как Scala не установлена)
    // def main(args: Array[String]): Unit = {
    //     val list = List(1, 2, 3, 4, 5)
    //     println(s"Сумма элементов списка $list равна ${sum(list)}")
    // }
}