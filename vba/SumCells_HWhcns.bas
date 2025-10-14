Function SumCells(rng As Range) As Variant
    ' Функция для вычисления суммы ячеек в заданном диапазоне
    ' Параметры:
    '   rng - диапазон ячеек Excel
    ' Возвращает:
    '   Сумму числовых значений в диапазоне
    '   Если ошибка, возвращает сообщение об ошибке

    On Error GoTo ErrorHandler

    Dim cell As Range
    Dim total As Double
    total = 0

    For Each cell In rng
        If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell

    SumCells = total
    Exit Function

ErrorHandler:
    SumCells = "Error: " & Err.Description
End Function