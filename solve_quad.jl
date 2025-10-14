function solve_quadratic(a, b, c)
    """
    Решает квадратное уравнение ax^2 + bx + c = 0.
    Возвращает кортеж (x1, x2) или (x1,) или ().
    """
    discriminant = b^2 - 4*a*c
    if discriminant > 0
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        x = -b / (2*a)
        return (x,)
    else
        return ()
    end
end

# Примеры использования
println(solve_quadratic(1, -5, 6))  # (3.0, 2.0) - два вещественных корня
println(solve_quadratic(1, -2, 1))  # (1.0,) - один вещественный корень
println(solve_quadratic(1, 0, 1))   # () - нет вещественных корней