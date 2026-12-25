`define KEEP (* keep *)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^ @attribute
                ^^^^ @attribute
                     ^^ @attribute
`define SIZE 32'h0001_00FF
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^ @constant.numeric.integer
               ^^ @type.builtin
                 ^^^^^^^^^ @constant.numeric.integer
`define INIT(func) \
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^^^ @variable.parameter
  .INIT_A(func('h1)), \
   ^^^^^^ @variable.parameter
          ^^^^ @function
               ^^ @type.builtin
                 ^ @constant.numeric.integer
  .INIT_B(func('h2)),
   ^^^^^^ @variable.parameter
          ^^^^ @function
               ^^ @type.builtin
                 ^ @constant.numeric.integer
`define NEXT(q) q <= d
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^ @variable
                  ^^ @operator
                     ^ @variable
`define EDGE(clk) posedge clk
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^^ @variable.parameter
                  ^^^^^^^ @keyword.operator
                          ^^^ @variable
`define NAME(x) x``_type
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^^^^ @variable
`define TEXT(x) `"x is wrong`"
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^^^^^^^^^^^^^^ @string
`define BEGIN(a) if (a) begin
^^^^^^^ @keyword.directive
        ^^^^^ @function.macro
              ^ @variable.parameter
                 ^^ @keyword.control.conditional
                     ^ @variable
                        ^^^^^ @keyword
`define STABLE(clk) @(posedge clk) disable iff (rst) req |-> ack
^^^^^^^ @keyword.directive
        ^^^^^^ @function.macro
               ^^^ @variable.parameter
                    ^ @operator
                      ^^^^^^^ @keyword.operator
                              ^^^ @variable
                                   ^^^^^^^ @keyword
                                           ^^^ @keyword.operator
                                                ^^^ @variable
                                                     ^^^ @variable
                                                         ^^^ @operator
                                                             ^^^ @variable
`define FROM(lhs) `COPY(, lhs, ., rhs, _)
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^^ @variable.parameter
                  ^^^^^ @function.macro
                          ^^^ @variable
                                  ^^^ @variable
                                       ^ @variable
