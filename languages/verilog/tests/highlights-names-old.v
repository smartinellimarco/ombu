`default_nettype none
^^^^^^^^^^^^^^^^ @keyword.directive
                 ^^^^ @type.builtin
`error "a.v goes first"
^^^^^^ @keyword.directive
       ^^^^^^^^^^^^^^^^ @string

module dff #(parameter W = C[3:0] + 1) (input clk, output [1:0] do,);
^^^^^^ @keyword.storage.type
       ^^^ @type
           ^ @operator
             ^^^^^^^^^ @keyword.storage.type
                       ^ @constant
                         ^ @operator
                           ^ @variable
                             ^ @constant.numeric.integer
                               ^ @constant.numeric.integer
                                  ^ @operator
                                    ^ @constant.numeric.integer
                                        ^^^^^ @keyword.storage.modifier
                                              ^^^ @variable.parameter
                                                   ^^^^^^ @keyword.storage.modifier
                                                           ^ @constant.numeric.integer
                                                             ^ @constant.numeric.integer
                                                                ^^ @variable.parameter
  $lcu #(.WIDTH(W)) _TECHMAP_REPLACE_ (.P(clk));
  ^^^^ @type
       ^ @operator
          ^^^^^ @variable.parameter
                ^ @constant
                    ^^^^^^^^^^^^^^^^^ @variable
                                        ^ @variable.parameter
                                          ^^^ @variable.parameter
  MX4 a.MUX4(.D3(clk));
  ^^^ @type
      ^ @variable
        ^^^^ @variable
              ^^ @variable.parameter
                 ^^^ @variable.parameter
  `MEMORY #(.B(1)) ref (.do(do));
  ^^^^^^^ @function.macro
          ^ @operator
             ^ @variable.parameter
               ^ @constant.numeric.integer
                   ^^^ @variable
                         ^^ @variable.parameter
                            ^^ @variable.parameter
  `REGS regs (.clk(clk));
  ^^^^^ @function.macro
        ^^^^ @variable
               ^^^ @variable.parameter
                   ^^^ @variable.parameter

  generate begin
  ^^^^^^^^ @keyword
           ^^^^^ @keyword
    wire expect;
    ^^^^ @type.builtin
         ^^^^^^ @variable
  end endgenerate
  ^^^ @keyword
      ^^^^^^^^^^^ @keyword

  specify
  ^^^^^^^ @keyword
    $setup(do, posedge clk, 1);
    ^^^^^^ @function.builtin
           ^^ @variable.parameter
               ^^^^^^^ @keyword.operator
                       ^^^ @variable.parameter
                            ^ @constant.numeric.integer
    if (clk === 1'b0) (clk => do) = 282;
    ^^ @keyword.control.conditional
        ^^^ @variable.parameter
            ^^^ @operator
                ^ @constant.numeric.integer
                 ^^ @type.builtin
                   ^ @constant.numeric.integer
                       ^^^ @variable.parameter
                           ^^ @operator
                              ^^ @variable.parameter
                                  ^ @operator
                                    ^^^ @constant.numeric.integer
  endspecify
  ^^^^^^^^^^ @keyword

  always @* begin
  ^^^^^^ @keyword
         ^^ @operator
            ^^^^^ @keyword
    restrict(do != 15);
    ^^^^^^^^ @keyword
             ^^ @variable.parameter
                ^^ @operator
                   ^^ @constant.numeric.integer
  end
  ^^^ @keyword
endmodule
^^^^^^^^^ @keyword.storage.type
