function avg = calculate_average(numbers)
% CALCULATE_AVERAGE Вычисляет среднее значение вектора чисел.
%    AVG = CALCULATE_AVERAGE(NUMBERS) принимает вектор NUMBERS и возвращает
%    его среднее значение как скаляр AVG.

    if isempty(numbers)
        error('Input vector cannot be empty.');
    end

    avg = sum(numbers) / length(numbers);

end