# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # y зависит от x с добавлением шума

# Создание имени файла
file_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Сохранение диаграммы рассеяния в файл
png(file_name, width = 800, height = 600)
plot(x, y, main = "Scatter Plot of Random Data", xlab = "X-axis", ylab = "Y-axis", pch = 19, col = "blue")
abline(lm(y ~ x), col = "red")  # Добавление линии регрессии
dev.off()

cat("Plot saved to:", file_name, "\n")