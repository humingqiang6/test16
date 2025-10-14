object ScalaSum {
  /**
   * Функция для суммирования списка чисел.
   *
   * @param numbers Список целых чисел.
   * @return Сумма всех чисел в списке.
   */
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Пример использования
  def main(args: Array[String]): Unit = {
    val exampleList = List(10, 20, 30, 40)
    println(s"Сумма элементов списка $exampleList равна ${sumList(exampleList)}.")
  }
}