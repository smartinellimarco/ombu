module a;
  generate begin
    b c (.d(e));
  end endgenerate

  generate
    if (W == 1) begin
      generate
        assign Y = 1;
      endgenerate
    end
    `ifdef B
    else if (W == 2)
      wire c = 1;
    `endif
  endgenerate

  `MEMORY #(
    .A(1),
    `ifdef B
    .B(2),
    `endif
    .C(3)
  ) b (
    .c(d)
  );
endmodule
