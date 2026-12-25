defmodule A do
  @spec a(b) ::
          c
  def a(b)
          ^ 2 eof
      when is_nil(b) do
    raise ArgumentError,
          "one " <>
            "two " <>
            "three"
  end

  defp d(
         e,
         f
       ) do
    if e and
         f do
      g
    end

    with {:ok, h} <- i(e),
         {:ok, j} <- k(f) do
      {:ok,
       {h, j}}
    end

    plug A.B,
             ^ 4 eof
      at: "/",
      from: :c

    assert l(e) ==
             "m"

    assert %{
             ^ 6 eof
             n: 1
           } = o

    assert o == [
                 ^ 6 eof
             1
           ]

    assert_receive %{
      p: 1
    }

    q =
      r(e, f) ++
        s

    [
      t:
        ^ 6 eof
        "u"
    ]

    for v <- e,
        w <- f,
        into: %{} do
      {v, w}
    end
  end
end
