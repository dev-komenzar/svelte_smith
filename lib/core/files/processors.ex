defmodule BaseFile do
  alias SvelteSmith.Core.Workspace

  defstruct name: nil,
            condition: nil

  @type name :: (Workspace.t() -> String.t())
  @type condition :: (Workspace.t() -> boolean()) | nil

  @type t :: %__MODULE__{
          name: name(),
          condition: condition()
        }
end

# 各 content_type 必要か？
defmodule ScriptFile do
  defstruct name: nil,
            condition: nil,
            content_type: :script,
            content: nil

  @type t :: %__MODULE__{
          name: BaseFile.name(),
          condition: BaseFile.condition(),
          content_type: :script,
          content: fun()
        }
end

defmodule TextFile do
  defstruct name: nil,
            condition: nil,
            content_type: :text,
            content: nil

  @type t :: %__MODULE__{
          name: BaseFile.name(),
          condition: BaseFile.condition(),
          content_type: :text,
          content: fun()
        }
end

defmodule SvelteFile do
  defstruct name: nil,
            condition: nil,
            content_type: :svelte,
            content: nil

  @type t :: %__MODULE__{
          name: BaseFile.name(),
          condition: BaseFile.condition(),
          content_type: :svelte,
          content: fun()
        }
end

# 面倒だからFileTypeでまとめてみた
defmodule FileType do
  alias SvelteSmith.Core.Workspace

  defstruct [:name, :condition, :content_type, :content]

  @type content_type ::
          :script
          | :text
          | :svelte
          | :json
          | :html
          | :css

  @type name :: (Workspace.t() -> String.t())
  @type condition :: (Workspace.t() -> boolean()) | nil

  @type t :: %__MODULE__{
          name: name(),
          condition: condition(),
          content_type: content_type(),
          content: fun()
        }

  @spec new(name(), condition(), content_type(), fun()) :: FileType.t()
  def new(name, condition \\ nil, content_type, content) do
    %__MODULE__{
      name: name,
      condition: condition,
      content_type: content_type,
      content: content
    }
  end
end
