open System
open System.IO

// Функция для обработки списка чисел: вычисление суммы, среднего, минимума и максимума
let processNumbers numbers =
    match numbers with
    | [] -> None // Если список пуст, возвращаем None
    | _ ->
        let sum = List.sum numbers
        let avg = List.average numbers
        let min = List.min numbers
        let max = List.max numbers
        Some (sum, avg, min, max)

// Генерация случайного имени файла
let generateRandomFileName extension =
    let random = Random()
    let randomPart = random.Next(100000, 999999) // 6-значное число
    sprintf "output_%d%s" randomPart extension

// Основная функция программы
[<EntryPoint>]
let main argv =
    // Входной список чисел
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

    // Обработка списка
    let results = processNumbers numbers

    // Формирование строки результата
    let outputText =
        match results with
        | Some (sum, avg, min, max) ->
            sprintf "Список: %A\nСумма: %d\nСреднее: %.2f\nМинимум: %d\nМаксимум: %d\n" numbers sum avg min max
        | None ->
            "Список чисел пуст.\n"

    // Генерация имени файла
    let fileName = generateRandomFileName ".txt"
    let filePath = Path.Combine(Directory.GetCurrentDirectory(), fileName)

    // Запись в файл
    File.WriteAllText(filePath, outputText)
    printfn "Результаты обработки списка чисел сохранены в файл: %s" filePath
    printfn "%s" outputText

    0 // Код возврата