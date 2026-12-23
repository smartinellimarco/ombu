module a(b, c);
  input b;
  always @(posedge b)
    if (c) begin
      d <= 1;
    end else
      e <= 2;
  always @(*)
    case (f)
      1: g = 1;
      default: g = 2;
    endcase
endmodule
