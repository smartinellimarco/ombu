defmodule A do
  @spec b(c()) :: d()
  def b(e)
      when e > 1 do
    receive do
      {:f, g} ->
        h(g)
        i = %{g | j: 1}
        {:noreply,
         i}
    end
  end

  defp k(l)
       when l > 1 do
    assert l =~
             "m"

    n =
      l +
        2
  end
end
