module a #(
  parameter b = 1
) (
  input c,
  output d
);
  typedef enum {
    E,
    F
  } g;
  always_ff @(posedge c) begin
    if (d)
      h <= 1;
    else begin
      i <= 2;
    end
    case (j)
      1: k = 1;
      default: begin
        k = 2;
      end
    endcase
  end
  l m (
    .n(n),
    .o(o)
  );
  function int p(
    int q
  );
    return 1;
  endfunction
  initial
    r = 1;
endmodule
