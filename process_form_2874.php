<?php
// Проверяем, был ли запрос методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Функция для очистки и проверки входных данных
    function test_input($data) {
        $data = trim($data); // Удаляем пробелы из начала и конца строки
        $data = stripslashes($data); // Удаляем экранирование символов
        $data = htmlspecialchars($data); // Преобразуем специальные символы в HTML сущности
        return $data;
    }

    // Получаем и очищаем данные из формы
    $name = $email = $comment = $website = "";
    $name = test_input($_POST["name"]);
    $email = test_input($_POST["email"]);
    $comment = test_input($_POST["comment"]);
    $website = test_input($_POST["website"]);

    // Здесь можно добавить дополнительную валидацию данных
    // Например, проверить формат email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        die("Неверный формат email");
    }

    // Подготовим данные для записи в файл
    $data_to_save = "Имя: " . $name . "\n";
    $data_to_save .= "Email: " . $email . "\n";
    $data_to_save .= "Комментарий: " . $comment . "\n";
    $data_to_save .= "Сайт: " . $website . "\n";
    $data_to_save .= "------------------------\n";

    // Указываем имя файла для сохранения данных
    $filename = "form_data.txt";

    // Открываем файл для дозаписи (или создаем, если его нет)
    $file = fopen($filename, "a");

    // Записываем данные в файл
    fwrite($file, $data_to_save);

    // Закрываем файл
    fclose($file);

    // Возвращаем успешный ответ
    echo "Данные успешно сохранены!";
} else {
    // Если запрос не POST, выводим сообщение
    echo "Доступ запрещен";
}
?>