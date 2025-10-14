<?php
// form_handler.php
// Обработка формы и сохранение данных в файл

// Указываем имя файла для сохранения данных
$filename = 'form_data.txt';

// Проверяем, был ли метод POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем данные из формы (пример с полями 'name' и 'email')
    $name = $_POST['name'] ?? 'Не указано';
    $email = $_POST['email'] ?? 'Не указано';

    // Подготавливаем строку для записи
    $data = date('Y-m-d H:i:s') . " - Имя: " . $name . ", Email: " . $email . "\n";

    // Открываем файл для дозаписи и записываем данные
    if (file_put_contents($filename, $data, FILE_APPEND | LOCK_EX)) {
        echo "Данные успешно сохранены в файл $filename.";
    } else {
        echo "Ошибка при попытке записи в файл $filename.";
    }
} else {
    echo "Данные должны быть отправлены методом POST.";
}
?>