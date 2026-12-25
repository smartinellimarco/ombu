Constructor A()
    b = 1
End Constructor

Destructor A()
    b = 2
End Destructor

Property A.b() As Integer
    Return 1
End Property

Operator A.Cast() As Integer
    Return 1
End Operator

Sub C()
    With a
        .b = 1
    End With

    Scope
        Dim d As Integer
    End Scope

    Select Case As Const e
    Case 1
        f = 1
    Case Else
        f = 2
    End Select
End Sub
