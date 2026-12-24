module m (...);
^ @class.around +2
^ @fold +2
^^^^^^^^^^^^^^^ @definition.module
       ^ @name
  input a;
endmodule
module n (input a `ONE, input b);
^ @class.around +9
^ @fold +9
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.module
       ^ @name
          ^^^^^^^ @parameter.around
          ^^^^^^^ @parameter.inside
                  ^^^^ @parameter.inside
                  ^^^^^ @parameter.around
                        ^^^^^^^ @parameter.around
                        ^^^^^^^ @parameter.inside
  `ASSERT(A, a && b |-> !c, clk)
  ^ @class.inside +7
          ^ @parameter.inside
          ^^ @parameter.around
             ^^^^^^^^^^^^^ @parameter.inside
             ^^^^^^^^^^^^^^ @parameter.around
                            ^^^ @parameter.around
                            ^^^ @parameter.inside
  $_DFF_N_ d (.C(a), .D(b), );
              ^^^^^ @parameter.inside
              ^^^^^^ @parameter.around
                     ^^^^^ @parameter.inside
                     ^^^^^^ @parameter.around
  A #(`P `Q) e (.X(1), `R([1:0]));
      ^^ @parameter.around
      ^^ @parameter.inside
         ^^ @parameter.around
         ^^ @parameter.inside
                ^^^^^ @parameter.inside
                ^^^^^^ @parameter.around
                       ^^^^^^^^^ @parameter.around
                       ^^^^^^^^^ @parameter.inside
                          ^^^^^ @parameter.around
                          ^^^^^ @parameter.inside
  specify
  ^ @fold +4
`ifdef T
    $setup(a, posedge b &&& !c, 0:1:2);
`endif
  endspecify
endmodule
