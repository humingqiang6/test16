function avg = calculateMean(vec)
    % CALCULATMEAN Вычисляет среднее значение вектора
    %   AVG = CALCULATMEAN(VEC) возвращает среднее значение элементов вектора VEC.
    if isempty(vec)
        avg = NaN; % или 0, в зависимости от предпочтений
        return;
    end
    avg = sum(vec) / length(vec);
end
