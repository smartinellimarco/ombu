defmodule A do
  def a(b) do
    case b do
      {:ok, c} ->
        c

      {:error, d} ->
        d
    end
    |> run()

    e =
      if b do
        1
      else
        2
      end

    f(
      b,
      c: 1
    )

    try do
      e
    rescue
      _ -> 3
    after
      4
    end
  end

  def g(x),
    do: x
end
