module top (
^^^^^^ @keyword.storage.type
       ^^^ @type
  input logic a_i,
  ^^^^^ @keyword.storage.modifier
        ^^^^^ @type.builtin
              ^^^ @variable.parameter
`ifdef WIDE
^^^^^^^ @keyword.directive
       ^^^^ @constant
  input logic [3:0] b_i
  ^^^^^ @keyword.storage.modifier
        ^^^^^ @type.builtin
               ^ @constant.numeric.integer
                 ^ @constant.numeric.integer
                    ^^^ @variable.parameter
`else
^^^^^ @keyword.directive
  input logic b_i
  ^^^^^ @keyword.storage.modifier
        ^^^^^ @type.builtin
              ^^^ @variable.parameter
`endif
^^^^^^ @keyword.directive
);
  unit #(
  ^^^^ @type
       ^ @operator
`ifdef WIDE
^^^^^^^ @keyword.directive
       ^^^^ @constant
    .Width(4)
     ^^^^^ @variable.parameter
           ^ @constant.numeric.integer
`else
^^^^^ @keyword.directive
    .Width(1)
     ^^^^^ @variable.parameter
           ^ @constant.numeric.integer
`endif
^^^^^^ @keyword.directive
  ) u (.a(a_i));
    ^ @variable
        ^ @variable.parameter
          ^^^ @variable.parameter
  `ASSERT(Held, ((a_i && b_i) |=> (a_i)))
  ^^^^^^^ @function.macro
          ^^^^ @variable
                  ^^^ @variable.parameter
                      ^^ @operator
                         ^^^ @variable.parameter
                              ^^^ @operator
                                   ^^^ @variable.parameter
endmodule
^^^^^^^^^ @keyword.storage.type
