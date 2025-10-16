# Генерация случайного имени файла для сохранения диаграммы
random_name <- paste0(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("/workspace/", random_name, ".png")

# Создание примерных данных для диаграммы рассеяния
x <- rnorm(50)
y <- rnorm(50)

# Создание диаграммы рассеяния
png(plot_filename, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X values", ylab = "Y values", pch = 16, col = "blue")
dev.off()

cat("Plot saved to:", plot_filename, "\n")