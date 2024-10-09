defmodule MyMacro do
  defmacro non_empty_string?(string) do
    quote do
      is_binary(unquote(string)) and
        String.length(unquote(string)) > 0
    end
  end
end
