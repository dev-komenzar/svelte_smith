defmodule SvelteSmith.Core.Workspace do
  defstruct ~w(options cwd prettier typescript kit dependencies)a

  @type t :: %__MODULE__{
          options: map(),
          cwd: String.t(),
          prettier: map(),
          typescript: map(),
          kit: map(),
          dependencies: map()
        }
end
