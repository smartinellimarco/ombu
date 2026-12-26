class A
  private def b
    if c
      d
    end
    e
  end

  def f(a: 1,
        b: 2)
    @a ||=
      begin
        b
      end
    expect { g }
      .to h.i
      .and j.k
    l = Pathname.new begin
      m
    rescue N,
           O
      p
    end
    q(
      r:
        s(
          t
        ),
      u: 1
    )
    "v" \
#        ^ 4 eof
      "w" \
      "x"
  end
end
