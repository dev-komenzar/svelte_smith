defmodule SvelteSmithTest do
  alias SvelteSmith.ShellCommand
  use ExUnit.Case

  doctest SvelteSmith

  test "resolve command" do
    shell_command = SvelteSmith.ShellCommand.resolve_command(:bun, "add", ["-D", "husky"])

    assert SvelteSmith.ShellCommand.to_list(shell_command) == ~w[bun add -D husky]

    assert SvelteSmith.ShellCommand.to_string(shell_command) == "bun add -D husky"

    assert %ShellCommand{
             agent: :npm,
             cmd: "npm",
             cmd_args: ["i", "eslint", "typescript-eslint"],
             should_check: false
           } ==
             SvelteSmith.ShellCommand.resolve_command(:npm, "add", ["eslint", "typescript-eslint"])
  end
end
