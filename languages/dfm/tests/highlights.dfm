inherited MainForm: TMainForm
^^^^^^^^^ @keyword
          ^^^^^^^^ @variable
                    ^^^^^^^^^ @type
  Caption = 'It''s'#13#10'b'
  ^^^^^^^ @variable.other.member
          ^ @operator
            ^^^ @string
               ^^ @constant.character.escape
                 ^^ @string
                   ^^^^^^ @constant.character.escape
                         ^^^ @string
  ClientHeight = 682
  ^^^^^^^^^^^^ @variable.other.member
               ^ @operator
                 ^^^ @constant.numeric.integer
  Scale = 1.5
  ^^^^^ @variable.other.member
        ^ @operator
          ^^^ @constant.numeric.float
  KeyPreview = True
  ^^^^^^^^^^ @variable.other.member
             ^ @operator
               ^^^^ @constant.builtin.boolean
  Font.Charset = DEFAULT_CHARSET
  ^^^^ @variable.other.member
       ^^^^^^^ @variable.other.member
               ^ @operator
                 ^^^^^^^^^^^^^^^ @constant
  Font.Style = [fsBold, fsItalic]
  ^^^^ @variable.other.member
       ^^^^^ @variable.other.member
             ^ @operator
                ^^^^^^ @constant
                        ^^^^^^^^ @constant
  ActiveControl = Edit1
  ^^^^^^^^^^^^^ @variable.other.member
                ^ @operator
                  ^^^^^ @variable
  Images = Module1.Icons
  ^^^^^^ @variable.other.member
         ^ @operator
           ^^^^^^^ @variable
                   ^^^^^ @variable
  OnCreate = FormCreate
  ^^^^^^^^ @variable.other.member
           ^ @operator
             ^^^^^^^^^^ @function
  object Panel1: TPanel [0]
  ^^^^^^ @keyword
         ^^^^^^ @variable
                 ^^^^^^ @type
                         ^ @constant.numeric.integer
    Color = $00FF8000
    ^^^^^ @variable.other.member
          ^ @operator
            ^^^^^^^^^ @constant.numeric.integer
    Data = {
    ^^^^ @variable.other.member
         ^ @operator
      0954506E
      ^^^^^^^^ @constant.numeric.integer
      67}
      ^^ @constant.numeric.integer
  end
  ^^^ @keyword
  object TLabel
  ^^^^^^ @keyword
         ^^^^^^ @type
    Hint = nil
    ^^^^ @variable.other.member
         ^ @operator
           ^^^ @constant.builtin
  end
  ^^^ @keyword
end
^^^ @keyword
