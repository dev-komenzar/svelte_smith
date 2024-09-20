defmodule SvelteSmith.Detector do
  def agents do
    [
      :npm,
      :yarn,
      :pnpm,
      :bun
    ]
  end

  def locks() do
    %{
      "bun.lockb" => :bun,
      "pnpm-lock.yaml" => :pnpm,
      "yarn.lock" => :yarn,
      "package-lock.json" => :npm,
      "npm-shrinkwrap.json" => :npm
    }
  end

  @spec detect() :: {:ok, :bun | :npm | :yarn | :pnpm} | {:error, binary()}
  def detect() do
    if {:error, reason} = File.cwd() do
      IO.inspect(reason)
    end

    {:ok, cwd} = File.cwd()

    found_locks =
      Map.keys(locks())
      |> Enum.filter(fn
        lockfile ->
          Path.join(cwd, lockfile)
          |> File.exists?()
      end)

    case found_locks do
      [] ->
        {:error, "No lock file found"}

      [_, _] ->
        {:error, "More file found than one"}

      [lockfile] ->
        {:ok, locks()[lockfile]}
    end
  end
end
