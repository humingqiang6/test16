const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Определение структуры точки
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*byte| {
        byte.* = @truncate(u8, std.crypto.random.int(u32) % 26 + 'a');
    }
    
    // Добавляем расширение .dat к имени файла
    var file_name_buffer: [32]u8 = undefined;
    const file_name = try std.fmt.bufPrint(&file_name_buffer, "{s}.dat", .{random_name[0..]});
    
    print("Сохраняем точку в файл: {s}\n", .{file_name});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Точка успешно сохранена в файл {s}\n", .{file_name});
}