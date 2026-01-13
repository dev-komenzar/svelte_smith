defmodule SvelteSmith do
  @moduledoc """
  Documentation for `SvelteSmith`.
  """
  alias SvelteSmith.Execute
  alias SvelteSmith.Detector
  alias SvelteSmith.ShellCommand

  defp get_agent() do
    case Detector.detect() do
      {:error, reason} ->
        raise "[Error] Package Manager Agent: #{reason}"

      {:ok, agent} ->
        agent
    end
  end

  defp husky(agent) do
    install_husky = fn ->
      {cmd, cmd_args} = ShellCommand.resolve_command(agent, "add", ["-D", "--no-cache", "husky"])

      ShellCommand.new(cmd, cmd_args)
      |> Execute.command()
    end

    husky_init = fn ->
      IO.puts("husky_init start")

      if agent == :yarn do
        IO.puts(
          "Cannot run `husky-init` with yarn. Please go to https://typicode.github.io/husky/how-to.html#manual-setup"
        )
      else
        {cmd, cmd_args} = ShellCommand.resolve_command(agent, "run", ["husky", "init"])

        ShellCommand.new(cmd, cmd_args, ".git can't be found", "Create git repository first")
        |> Execute.command()
      end

      IO.puts("husky_init end")
    end

    write_pre_script = fn ->
      IO.puts("write_pre_script start")
      # `.husky/pre-commit` exist?
      unless File.exists?(".husky/pre-commit") do
        raise "Pre-commit sript file does NOT exist"
      end

      # agent run lint-staged を書き込む
      # TODO: 書き込むタスクを複数設定できるように

      agent
      |> ShellCommand.resolve_command("run", ["lint-staged"])
      |> ShellCommand.getCmdString()
      |> then(fn cmd ->
        case File.write(".husky/pre-commit", cmd) do
          {:error, reason} ->
            IO.puts("error of wiriting command #{cmd} to .husky/pre-commit")
            IO.inspect(reason)
            {:error, reason}

          :ok ->
            IO.puts("command `#{cmd}` written to .husky/pre-commit successfully")
        end
      end)
    end

    install_husky.()
    husky_init.()
    write_pre_script.()
  end

  def execute() do
    agent = get_agent()
    husky(agent)
  end
end
