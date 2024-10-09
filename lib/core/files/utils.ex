defmodule SvelteSmith.Core.Files do
  def common_file_path do
    %{
      package_json: "package.json",
      svelte_config: "svelte.config.js"
    }
  end

  def read_file!(%{cwd: cwd}, file_name) do
    result =
      Path.join(cwd, file_name)
      |> File.read()

    case result do
      {:ok, data} ->
        IO.puts(data)
        data

      {:error, reason} ->
        raise "error in reading file: #{file_name}\n" <>
                "reason: #{reason}"
    end
  end
end
