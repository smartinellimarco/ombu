# a
^^^ @comment.line
/* b */
^^^^^^^ @comment.block
resource "aws_x" "web" {
^^^^^^^^ @keyword
         ^ @string
          ^^^^^ @string
                       ^ @punctuation.bracket
  count = var.a ? 1 : 2
  ^^^^^ @variable.other.member
        ^ @operator
          ^^^ @variable.builtin
             ^ @punctuation.delimiter
              ^ @variable.other.member
                ^ @operator
                  ^ @constant.numeric
                    ^ @punctuation.delimiter
  tags = { Name = "a${local.b}", "c" = null }
  ^^^^ @variable.other.member
           ^^^^ @variable.other.member
                    ^^ @punctuation.special
                      ^^^^^ @variable.builtin
                            ^ @variable.other.member
                             ^ @punctuation.special
                                       ^^^^ @constant.builtin
  l = [for k, v in f(k...) : upper(k) if true]
       ^^^ @keyword.control.repeat
           ^ @variable.parameter
                ^^ @keyword.control.repeat
                   ^ @function
                     ^ @variable.parameter
                      ^^^ @operator
                             ^^^^^ @function
                                   ^ @variable.parameter
                                      ^^ @keyword.control.conditional
                                         ^^^^ @constant.builtin.boolean
  ebs {
  ^^^ @type
    e = each.value
        ^^^^ @variable.builtin
             ^^^^^ @variable.other.member
  }
  s = <<EOT
      ^^^^^ @label
a
^ @string
EOT
^^^ @label
}
variable "a" {
^^^^^^^^ @keyword
  type = list(string)
  ^^^^ @variable.other.member
         ^^^^ @type.builtin
              ^^^^^^ @type.builtin
}
