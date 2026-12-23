`include "a.svh"
^^^^^^^^ @keyword.control.import
         ^^^^^^^ @string.special.path
`define W(x) x
^^^^^^^ @keyword.directive
        ^ @function.macro
          ^ @variable.parameter
`ifdef FOO
       ^^^ @constant
package p;
^^^^^^^ @keyword.storage.type
        ^ @namespace
  typedef enum logic [1:0] {A, B = 1} st_t;
  ^^^^^^^ @keyword.storage.type
          ^^^^ @keyword.storage.type
               ^^^^^ @type.builtin
                            ^ @type.enum.variant
                                      ^^^^ @type
endpackage
^^^^^^^^^^ @keyword.storage.type
import p::*;
^^^^^^ @keyword.control.import
       ^ @namespace
        ^^ @punctuation.delimiter
          ^ @operator
interface ifc (input logic clk);
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
               ^^^^^ @keyword.storage.modifier
  modport m (input clk);
  ^^^^^^^ @keyword.storage.type
          ^ @type
endinterface
class C #(type T = int) extends D;
^^^^^ @keyword.storage.type
      ^ @type
               ^ @type
                        ^^^^^^^ @keyword
                                ^ @type
  rand int x;
  ^^^^ @keyword.storage.modifier
       ^^^ @type.builtin
           ^ @variable.other.member
  constraint c { x > 0; }
  ^^^^^^^^^^ @keyword.storage.type
                   ^ @operator
  function new(string n = "a"); super.new(n); this.x = 1; endfunction
  ^^^^^^^^ @keyword.function
           ^^^ @constructor
                      ^ @variable.parameter
                          ^^^ @string
                                ^^^^^ @variable.builtin
                                      ^^^ @constructor
                                          ^ @variable.parameter
                                              ^^^^ @variable.builtin
                                                   ^ @variable.other.member
                                                          ^^^^^^^^^^^ @keyword.function
  virtual task run(ref int a);
  ^^^^^^^ @keyword.storage.modifier
          ^^^^ @keyword.function
               ^^^ @function
                   ^^^ @keyword.storage.modifier
    forever @(posedge clk);
    ^^^^^^^ @keyword.control.repeat
            ^ @operator
              ^^^^^^^ @keyword.operator
  endtask
endclass
(* keep = "true" *) module foo #(parameter int N = 4) (input logic [N-1:0] a, ifc.m b);
^^ @attribute
   ^^^^ @attribute
                 ^^ @attribute
                    ^^^^^^ @keyword.storage.type
                           ^^^ @type
                                 ^^^^^^^^^ @keyword.storage.type
                                               ^ @constant
                                                   ^ @constant.numeric.integer
                                                                     ^ @operator
                                                                           ^ @variable.parameter
                                                                                    ^ @variable.parameter
  st_t s;
  ^^^^ @type
       ^ @variable
  p::st_t z;
     ^^^^ @type
  wire w;
  ^^^^ @type.builtin
  assign c = a[0] ? 1«'b1» : '0;
  ^^^^^^ @keyword
         ^ @variable
             ^ @variable.parameter
                  ^ @operator
                    ^^ @constant.numeric.integer
                           ^ @operator
                             ^^ @constant.numeric.integer
  always_ff @(posedge clk or negedge rst) begin : lbl
  ^^^^^^^^^ @keyword
                          ^^ @keyword.operator
                             ^^^^^^^ @keyword.operator
                                          ^^^^^ @keyword
                                                  ^^^ @label
    if (!rst) q <= '0; else q <= q + 1;
    ^^ @keyword.control.conditional
        ^ @operator
                ^^ @operator
                   ^^ @constant.numeric.integer
                       ^^^^ @keyword.control.conditional
    unique case (st) A: s.a = 1; default: ; endcase
    ^^^^^^ @keyword.storage.modifier
           ^^^^ @keyword.control.conditional
                          ^ @variable.other.member
                                 ^^^^^^^ @keyword.control.conditional
                                            ^^^^^^^ @keyword.control.conditional
  end
  ^^^ @keyword
  generate
  ^^^^^^^^ @keyword
    for (genvar g = 0; g < N; g++) begin : gen
    ^^^ @keyword.control.repeat
         ^^^^^^ @keyword.storage.type
                           ^ @constant
                                           ^^^ @label
      bar #(.N(3)) u_bar (.clk(clk), .*);
      ^^^ @type
             ^ @variable.parameter
                   ^^^^^ @variable
                           ^^^ @variable.parameter
                               ^^^ @variable
                                     ^^ @operator
    end
  endgenerate
  function automatic logic [3:0] f(input logic x);
           ^^^^^^^^^ @keyword.storage.modifier
                                 ^ @function
    void'(g(1)); q.push_back(1); p.go(2);
    ^^^^^ @type.builtin
          ^ @function
                   ^^^^^^^^^ @function.method
                                   ^^ @function.method
    obj = Cls#(int)::type_id::create("n\n", null);
          ^^^ @type
                              ^^^^^^ @function.method
                                       ^^ @constant.character.escape
                                            ^^^^ @constant.builtin
    `uvm_info("a", $sformatf("b"), UVM_LOW)
     ^^^^^^^^ @function.macro
                   ^^^^^^^^^ @function.builtin
    return x inside {1, 2};
    ^^^^^^ @keyword.control.return
           ^ @variable.parameter
             ^^^^^^ @keyword.operator
  endfunction
  ^^^^^^^^^^^ @keyword.function
  initial fork #10ns a = 1.5e3; join_none
  ^^^^^^^ @keyword
          ^^^^ @keyword
                ^^ @constant.numeric.integer
                  ^^ @type
                         ^^^^^ @constant.numeric.float
                                ^^^^^^^^^ @keyword
  assert property (@(posedge clk) a |-> ##1 b) else $error("x");
  ^^^^^^ @keyword
         ^^^^^^^^ @keyword.function
                                    ^^^ @operator
                                        ^^ @operator
                                                    ^^^^^^ @function.builtin
endmodule
