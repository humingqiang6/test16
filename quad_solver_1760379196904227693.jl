# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a, b, c)
    # Проверка, является ли a нулем
    if a == 0
        if b == 0
            # Если a и b равны нулю, уравнение не является квадратным и не линейным
            if c == 0
                return "Бесконечно много решений (0 = 0)"
            else
                return "Нет решений (противоречие)"
            end
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end

    # Вычисление дискриминанта
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return [x1, x2]
    end
end

# Пример использования:
# println(solve_quadratic(1, -5, 6)) # [3.0, 2.0]
# println(solve_quadratic(1, -2, 1)) # [1.0]
# println(solve_quadratic(1, 0, 1))  # [0.0 + 1.0im, 0.0 - 1.0im]
