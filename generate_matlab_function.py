import os
import tempfile
import random
import string

def generate_random_matlab_filename(ext='.m'):
    """Генерирует случайное имя файла с указанным расширением."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{ext}"

# Определяем содержимое функции MATLAB
matlab_function_code = '''function avg = calculateMean(vec)
    % CALCULATMEAN Вычисляет среднее значение вектора
    %   AVG = CALCULATMEAN(VEC) возвращает среднее значение элементов вектора VEC.
    if isempty(vec)
        avg = NaN; % или 0, в зависимости от предпочтений
        return;
    end
    avg = sum(vec) / length(vec);
end
'''

# Генерируем случайное имя файла
random_filename = generate_random_matlab_filename()

# Записываем содержимое в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(matlab_function_code)

print(f"Функция MATLAB сохранена в файл: {random_filename}")