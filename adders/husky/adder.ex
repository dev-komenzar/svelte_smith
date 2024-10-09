defmodule Adders.Husky do
  alias SvelteSmith.ShellCommand
  alias Core.Adder.Config.{AdderConfigMetadata, PackageDefinition}
  alias ESTree.Tools.{Builder, Generator}

  defp get_agent() do
    case SvelteSmith.Detector.detect() do
      {:error, reason} ->
        raise "[Error] Package Manager Agent: #{reason}"

      {:ok, agent} ->
        agent
    end
  end

  @spec append_string(String.t(), String.t()) :: String.t()
  defp append_string(append, content)
       when is_binary(append) and is_binary(content) do
    content <> "\n" <> append
  end

  @spec exist?(String.t()) :: boolean()
  defp exist?(file_name) when is_binary(file_name) do
    File.exists?(file_name)
  end

  defp metadata() do
    AdderConfigMetadata.new(
      "husky",
      nil,
      "husky",
      "Husky enhances your commits and more 🐶 woof!",
      %{
        svelte: true,
        kit: true
      },
      "https://typicode.github.io/husky/"
    )
  end

  defp package_husky() do
    PackageDefinition.new("husky", "^9.1.6", true)
  end

  defp package_lint_staged() do
    PackageDefinition.new("lint-staged", "^15.2.10", true)
  end

  defp file_precommit() do
    FileType.new(
      fn _ -> ".husky/pre-commit" end,
      fn _ -> !exist?("./husky/pre-commit") end,
      :text,
      fn %{content: content} when is_binary(content) ->
        agent = get_agent()

        ShellCommand.resolve_command(
          agent,
          "run",
          ["lint-staged"]
        )
        |> ShellCommand.to_string()
        |> append_string(content)
      end
    )
  end

  defp file_lintstaged_config() do
    FileType.new(
      fn _ -> "lint-staged.config.mjs" end,
      fn _ -> !exist?("lint-staged.config.mjs") end,
      :script,
      fn content ->
        agent = get_agent()

        script =
          ShellCommand.resolve_command(
            agent,
            "run",
            ["lint"]
          )
          |> ShellCommand.to_string()

        # Build JS AST
        ast =
          Builder.export_default_declaration(
            Builder.object_expression([
              Builder.property(
                Builder.identifier("\'*\'"),
                Builder.identifier(script)
              )
            ])
          )

        text = Generator.generate(ast)

        append_string(text, content)
      end
    )
  end

  @spec config() :: Core.Adder.Config.t()
  def config() do
    Core.Adder.Config.define_adder_config(%Core.Adder.Config{
      metadata: metadata(),
      options: %{},
      packages: [
        package_husky(),
        package_lint_staged()
      ],
      files: [
        file_precommit(),
        file_lintstaged_config()
      ]
    })
  end
end
