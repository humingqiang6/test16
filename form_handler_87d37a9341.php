<?php
// form_handler_87d37a9341.php
// Простой обработчик формы, сохраняющий данные в лог-файл

$logFile = 'submissions.log';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем и очищаем данные из формы
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');

    // Простая валидация
    if (!empty($name) && !empty($email) && filter_var($email, FILTER_VALIDATE_EMAIL)) {
        // Форматируем строку для лога
        $logEntry = date('Y-m-d H:i:s') . " | Name: " . $name . " | Email: " . $email . "\n";

        // Пытаемся заблокировать файл и записать данные
        $fileHandle = fopen($logFile, 'a');
        if ($fileHandle) {
            if (flock($fileHandle, LOCK_EX)) {
                fwrite($fileHandle, $logEntry);
                fflush($fileHandle);
                flock($fileHandle, LOCK_UN);
                echo "Данные успешно сохранены.";
            } else {
                http_response_code(500);
                echo "Ошибка при блокировке файла.";
            }
            fclose($fileHandle);
        } else {
            http_response_code(500);
            echo "Ошибка при открытии файла лога.";
        }
    } else {
        http_response_code(400);
        echo "Неверный ввод: убедитесь, что имя и email заполнены корректно.";
    }
} else {
    // Отображаем саму форму, если это не POST-запрос
    ?>
    <!DOCTYPE html>
    <html>
    <head><title>Форма обратной связи</title></head>
    <body>
        <h2>Форма обратной связи</h2>
        <form method="post">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name" required><br><br>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br><br>
            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>