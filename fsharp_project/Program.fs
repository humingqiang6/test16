open System

// Функция для обработки списка чисел: вычисление суммы и нахождение максимального значения
let processNumbers numbers =
    match numbers with
    | [] -> (0, None) // Если список пуст, сумма 0, максимума нет
    | _ -> 
        let sum = List.sum numbers
        let max = List.max numbers
        (sum, Some max)

[<EntryPoint>]
let main argv =
    // Пример списка чисел
    let numbers = [1; 5; -2; 8; 3; 9; -1; 7]

    // Обработка списка
    let total, maxValue = processNumbers numbers

    // Вывод результатов в консоль
    printfn "Исходный список: %A" numbers
    printfn "Сумма: %d" total
    match maxValue with
    | Some v -> printfn "Максимальное значение: %d" v
    | None -> printfn "Максимальное значение: отсутствует"

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "results_%d.txt" (random.Next(1000, 9999))

    // Формирование строки результата
    let resultText = sprintf "Source List: %A\nSum: %d\nMax Value: %A" numbers total maxValue

    // Сохранение результата в файл
    System.IO.File.WriteAllText(fileName, resultText)
    printfn "Результаты сохранены в файл: %s" fileName

    0 // Возврат кода завершения