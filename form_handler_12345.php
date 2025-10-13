<?php
// form_handler_12345.php
// Простой скрипт PHP для обработки данных формы

// Установим заголовки для предотвращения кэширования
header("Cache-Control: no-cache, must-revalidate");
header("Expires: Mon, 26 Jul 1997 05:00:00 GMT");

// Проверим, был ли запрос отправлен методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Определим массив для хранения ошибок
    $errors = [];

    // Обработаем имя
    $name = trim($_POST['name'] ?? '');
    if (empty($name)) {
        $errors[] = 'Имя обязательно.';
    } elseif (strlen($name) > 100) {
        $errors[] = 'Имя слишком длинное.';
    }

    // Обработаем email
    $email = trim($_POST['email'] ?? '');
    if (empty($email)) {
        $errors[] = 'Email обязателен.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Неверный формат email.';
    }

    // Обработаем сообщение
    $message = trim($_POST['message'] ?? '');
    if (empty($message)) {
        $errors[] = 'Сообщение обязательно.';
    } elseif (strlen($message) > 500) {
        $errors[] = 'Сообщение слишком длинное.';
    }

    // Если ошибок нет, сохраним данные
    if (empty($errors)) {
        // Путь к файлу для сохранения данных
        $data_file = 'form_submissions.txt';

        // Подготовим строку данных
        $data_line = date('Y-m-d H:i:s') . " | Имя: $name | Email: $email | Сообщение: $message\n";

        // Попытаемся записать данные в файл
        if (file_put_contents($data_file, $data_line, FILE_APPEND | LOCK_EX)) {
            echo "<h2>Спасибо за ваше сообщение, $name!</h2>";
            echo "<p>Ваши данные были успешно сохранены.</p>";
        } else {
            echo "<h2>Произошла ошибка при сохранении данных.</h2>";
            echo "<p>Пожалуйста, попробуйте позже.</p>";
        }
    } else {
        // Выведем ошибки
        echo "<h2>Произошли ошибки при отправке формы:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . htmlspecialchars($error) . "</li>";
        }
        echo "</ul>";
        echo '<a href="javascript:history.back()">Вернуться к форме</a>';
    }
} else {
    // Если это не POST-запрос, выведем сообщение
    echo "<h2>Неверный метод запроса.</h2>";
    echo "<p>Для отправки формы используйте POST-метод.</p>";
}
?>