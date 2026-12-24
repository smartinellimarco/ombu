module a;
  initial begin
//             ^ 4
`ifdef X
//      ^ 4
    a = 1;
//        ^ 4
`else
//   ^ 4
    a = 2;
//        ^ 4
`endif
//    ^ 4
  end
endmodule
