Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If ws.UsedRange.Columns.Count >= 1 Then
        ws.Columns(1).ColumnWidth = 20
    End If
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numeric columns with currency or number formatting
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Apply number formatting to cells with numbers
            If InStr(cell.Value, ".") > 0 Then
                cell.NumberFormat = "#,##0.00"
            Else
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Format date columns if any
    Dim dateCell As Range
    For Each dateCell In ws.UsedRange
        If IsDate(dateCell.Value) Then
            dateCell.NumberFormat = "mm/dd/yyyy"
        End If
    Next dateCell
    
    ' Add alternating row colors for better readability
    Dim i As Long
    Dim lastRow As Long
    Dim lastCol As Long
    
    lastRow = ws.UsedRange.Rows.Count + ws.UsedRange.Row - 1
    lastCol = ws.UsedRange.Columns.Count + ws.UsedRange.Column - 1
    
    For i = 2 To lastRow ' Start from row 2 to skip headers
        If i Mod 2 = 0 Then ' Even rows get light gray background
            ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(242, 242, 242)
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub