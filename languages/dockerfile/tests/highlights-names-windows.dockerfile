# escape=`
^^^^^^^^^^ @comment.line
FROM a
^^^^ @keyword
     ^ @type
ENV A=C:\Windows\Temp `
^^^ @keyword
    ^ @variable
     ^ @operator
      ^^^^^^^^^^^^^^^ @string
    B=yyyy'-'MM"T"
    ^ @variable
     ^ @operator
      ^^^^^^^^^^^^ @string
