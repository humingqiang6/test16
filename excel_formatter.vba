' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro applies basic formatting to the active worksheet.
    '

    ' Format the header row (Row 1)
    With Rows("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(0, 176, 240) ' Light blue background
        .Font.Color = RGB(255, 255, 255)   ' White font
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit all columns
    Columns("A:Z").EntireColumn.AutoFit

    ' Format any cells with numbers in the data range (e.g., B2:D10)
    ' This example assumes data is in columns B through D, starting at row 2.
    ' Adjust the range as needed or use a dynamic range.
    Dim data_range As String
    data_range = "B2:D10" ' You can make this dynamic if needed

    With Range(data_range)
        .NumberFormat = "#,##0.00" ' Format numbers with two decimal places
        .HorizontalAlignment = xlRight
    End With

    ' Add borders to the data range
    With Range("A1:D10").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = xlAutomatic
    End With

    MsgBox "Worksheet formatting complete!", vbInformation
End Sub