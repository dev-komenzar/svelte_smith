defmodule SvelteSmithTest do
  use ExUnit.Case
  doctest SvelteSmith

  test "greets the world" do
    assert SvelteSmith.hello() == :world
  end
end
