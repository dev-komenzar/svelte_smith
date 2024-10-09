defmodule MySigils do
  @moduledoc """
  Utility sigil `~n`.

  `
  ~n(abc sample 0 01 10) is ["abc", "sample", 0 ,1, 10]
  `

  """
  def sigil_n(string, _opts) do
    string
    |> String.split(" ", trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.map(fn item ->
      case Integer.parse(item) do
        {number, ""} -> number
        _ -> item
      end
    end)
  end
end
