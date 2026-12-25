defmodule A do
  @type t :: %__MODULE__{
          id: B.id()
        }

  @callback c(
              d :: E.t(),
              f :: G.t()
            ) :: :ok

  config :h, I,
    j: 1,
    k: 2

  def l(
        "m",
        n
      ) do
    {:ok,
     o}
  end
end
