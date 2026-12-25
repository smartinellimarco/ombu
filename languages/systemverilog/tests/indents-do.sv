module a;
  initial begin
    do
      b();
    while (c);

    do begin
      d();
    end while (e);

    forever
      f();

    while (g)
      h();

    repeat (2)
      i();

    for (int j = 0; j < 2; j++)
      k();

    foreach (l[m])
      n();

    if (o)
      p();
    else
      q();
  end
endmodule
