defmodule SvelteSmith.Core.Files do
  alias SvelteSmith.Core.Workspace
  require MyMacro

  @spec common_file_path() :: %{package_json: String.t(), svelte_config: String.t()}
  def common_file_path do
    %{
      package_json: "package.json",
      svelte_config: "svelte.config.js"
    }
  end

  def get_abs_file_path(cwd, file_name) do
    Path.join(cwd, file_name)
  end

  def read_file!(%{cwd: cwd}, file_name) do
    result =
      get_abs_file_path(cwd, file_name)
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

  @doc """
  Write `content` to `file_path`.
  BE AWARE the previous contents are overwritten if the file exists.
  """
  def write_file(
        %{cwd: cwd},
        file_path,
        content
      ) do
    abs_file_path = get_abs_file_path(cwd, file_path)
    abs_dir_path = Path.dirname(abs_file_path)

    content = check_end(content, "\n")

    if !dir_exist?(abs_dir_path) do
      File.mkdir!(abs_dir_path)
    end

    File.write!(abs_file_path, content)
  end

  defp check_end(string, end_with) do
    if MyMacro.non_empty_string?(string) and
         String.ends_with?(string, end_with) do
      string <> end_with
    else
      string
    end
  end

  defp dir_exist?(path) do
    File.dir?(path) and File.exists?(path)
  end

  @spec file_exists_workspace(Workspace.t(), String.t()) :: boolean()
  def file_exists_workspace(workspace, file_path) do
    get_abs_file_path(workspace.cws, file_path)
    |> File.exists?()
  end
end
