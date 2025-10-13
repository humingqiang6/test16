<?php
// Простой скрипт PHP для обработки формы

// Проверяем, был ли запрос отправлен методом POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Получаем и очищаем данные из формы
    $name = htmlspecialchars($_POST["name"]);
    $email = htmlspecialchars($_POST["email"]);
    $message = htmlspecialchars($_POST["message"]);

    // Здесь можно добавить дополнительную валидацию данных

    // Пример сохранения данных в файл
    $data = "Имя: $name\nEmail: $email\nСообщение: $message\n------------------------\n";
    $filename = "form_data_" . date("Y-m-d") . ".txt";
    file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);

    // Отправляем ответ пользователю
    echo "<h2>Спасибо за ваше сообщение, $name!</h2>";
    echo "<p>Ваши данные были сохранены.</p>";
} else {
    // Если запрос не POST, отображаем форму
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Форма обратной связи</title>
    </head>
    <body>
        <h2>Форма обратной связи</h2>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]);?>">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name" required><br><br>

            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" required><br><br>

            <label for="message">Сообщение:</label><br>
            <textarea id="message" name="message" rows="4" cols="50" required></textarea><br><br>

            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>