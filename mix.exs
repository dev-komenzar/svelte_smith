defmodule SvelteSmith.MixProject do
  use Mix.Project

  def project do
    [
      app: :svelte_smith,
      version: "0.1.0",
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      escript: escript(),
      elixirc_paths: elixirc_paths(Mix.env())
    ]
  end

  def escript do
    [main_module: SvelteSmith.Cli]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      # {:dep_from_hexpm, "~> 0.3.0"},
      # {:dep_from_git, git: "https://github.com/elixir-lang/my_dep.git", tag: "0.1.0"}
      {:estree, "~> 2.7.0"},
      {:jason, "~> 1.4"}
    ]
  end

  defp elixirc_paths(:test), do: ~w[lib adders test]
  defp elixirc_paths(_), do: ~w[lib adders]
end
