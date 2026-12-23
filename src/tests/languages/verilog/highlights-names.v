`timescale 1ns / 1ps
^^^^^^^^^^ @keyword.directive
           ^ @constant.numeric.integer
            ^^ @type
module counter #(parameter N = 4) (input clk, output reg [N-1:0] q);
^^^^^^ @keyword.storage.type
       ^^^^^^^ @type
                 ^^^^^^^^^ @keyword.storage.type
                           ^ @constant
                                   ^^^^^ @keyword.storage.modifier
                                                     ^^^ @type.builtin
                                                                 ^ @variable.parameter
  wire [7:0] w = 8'hFF;
  ^^^^ @type.builtin
                 ^ @constant.numeric.integer
                  ^^ @type.builtin
  integer i;
          ^ @variable
  always @(posedge clk or negedge rst)
  ^^^^^^ @keyword
           ^^^^^^^ @keyword.operator
                       ^^ @keyword.operator
    if (!rst) q <= 0; else q <= q + 1;
    ^^ @keyword.control.conditional
         ^^^ @variable
                ^^ @operator
  dec u0 (.clk(clk));
  ^^^ @type
      ^^ @variable
           ^^^ @variable.parameter
  function [3:0] f; input x; f = x; endfunction
  ^^^^^^^^ @keyword.function
                 ^ @function
                          ^ @variable.parameter
                                    ^^^^^^^^^^^ @keyword.function
  initial begin $display("x %d\n", i); #10 $finish; end
  ^^^^^^^ @keyword
                ^^^^^^^^ @function.builtin
                              ^^ @constant.character.escape
                                           ^^^^^^^ @function.builtin
endmodule
