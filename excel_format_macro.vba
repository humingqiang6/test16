Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' Formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Set the title in cell A1 and merge cells A1 to D1
    Range("A1:D1").Merge
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").HorizontalAlignment = xlCenter

    ' Add headers in row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Q1 Sales"
    Range("C3").Value = "Q2 Sales"
    Range("D3").Value = "Q3 Sales"

    ' Format headers
    Range("A3:D3").Font.Bold = True
    Range("A3:D3").Interior.Color = RGB(200, 200, 200) ' Light grey background

    ' Auto-fit columns
    Columns("A:D").AutoFit

    ' Add some sample data below headers
    Range("A4").Value = "Widget A"
    Range("B4").Value = 1500
    Range("C4").Value = 1800
    Range("D4").Value = 2100

    Range("A5").Value = "Widget B"
    Range("B5").Value = 2200
    Range("C5").Value = 2300
    Range("D5").Value = 2400

    ' Format the data range with borders
    Dim dataRange As Range
    Set dataRange = Range("A3:D" & Range("A" & Rows.Count).End(xlUp).Row)
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With

End Sub
