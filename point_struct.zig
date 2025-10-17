// Определение структуры точки на языке Zig
const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

// Функция для создания новой точки
pub fn createPoint(x: f32, y: f32) Point {
    return Point{ .x = x, .y = y };
}

// Основная функция
pub fn main() void {
    // Создаем экземпляр точки
    var point = createPoint(3.5, 7.2);
    
    // Выводим информацию о точке
    point.print();
    
    // Записываем информацию о точке в файл
    const file = std.fs.cwd().createFile("point_info.txt", .{}) catch |err| {
        std.debug.print("Error creating file: {}\n", .{err});
        return;
    };
    defer file.close();
    
    file.writeAll("Point coordinates:\n") catch |err| {
        std.debug.print("Error writing to file: {}\n", .{err});
        return;
    };
    
    const output = std.fmt.allocPrint(std.heap.page_allocator, "x: {}, y: {}\n", .{ point.x, point.y }) catch |err| {
        std.debug.print("Error formatting string: {}\n", .{err});
        return;
    };
    defer std.heap.page_allocator.free(output);
    
    file.writeAll(output) catch |err| {
        std.debug.print("Error writing to file: {}\n", .{err});
        return;
    };
    
    std.debug.print("Point information saved to point_info.txt\n", .{});
}