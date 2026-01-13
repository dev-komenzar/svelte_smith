defmodule SvelteSmith.Cli do
  def main(args \\ []) do
    IO.inspect(args)
    SvelteSmith.execute()
  end
end
