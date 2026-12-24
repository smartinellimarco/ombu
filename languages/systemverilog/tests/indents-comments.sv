module a #(
  // below
  parameter b = 1
) ( // after
  input c,
  output d
);
  // below
  typedef enum { // after
    E,
    F
  } g;
  always_ff @(posedge c) begin
    // below
    if (d) // after
      h <= 1;
    else begin
      // below
      i <= 2;
    end
    case (j) // after
      1: k = 1;
      default: begin
        // below
        k = 2;
      end
    endcase
  end
  l m ( // after
    .n(n),
    .o(o)
  );
  function int p(
    // below
    int q
  ); // after
    return 1;
  endfunction
  initial
    // below
    r = 1;
endmodule
