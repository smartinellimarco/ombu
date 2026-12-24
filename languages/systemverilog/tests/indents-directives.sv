(* blackbox *)
module a (
  input b,
  output c
);
`ifdef D
  parameter E = 1;
`endif

  initial begin
    if (b) begin
`ifdef F
      g();
`else
      h();
`endif
    end
  end
endmodule
