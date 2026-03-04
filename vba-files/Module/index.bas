Attribute VB_Name = "index"
Function GetHtmlInnerText(url As String, selector1 As String, Optional selector2 As String = "") As Variant

    Dim http As Object
    Dim html As Object
    Dim level1 As Object
    Dim level2 As Object
    Dim i As Long, j As Long
    Dim results() As String
    Dim count As Long

    Set http = CreateObject("MSXML2.XMLHTTP")
    http.Open "GET", url, False
    http.send
    
    Set html = CreateObject("HTMLFILE")
    html.body.innerHTML = http.responseText
    
    ' タグ優先、なければクラス
    Set level1 = html.getElementsByTagName(selector1)
    If level1.Length = 0 Then
        Set level1 = html.getElementsByClassName(selector1)
    End If
    
    If selector2 = "" Then
        
        ReDim results(level1.Length - 1)
        
        For i = 0 To level1.Length - 1
            results(i) = Trim(level1(i).innerText)
        Next i
        
    Else
        
        For i = 0 To level1.Length - 1
            
            Set level2 = level1(i).getElementsByTagName(selector2)
            
            If level2.Length = 0 Then
                Set level2 = level1(i).getElementsByClassName(selector2)
            End If
            
            For j = 0 To level2.Length - 1
                ReDim Preserve results(count)
                results(count) = Trim(level2(j).innerText)
                count = count + 1
            Next j
            
        Next i
        
    End If
    
    GetHtmlInnerText = Application.Transpose(results)

End Function
