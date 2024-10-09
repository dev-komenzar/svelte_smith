defmodule Core.Adder.Config do
  defmodule AdderConfigMetadata do
    defstruct [
      :id,
      :alias_name,
      :name,
      :description,
      :environments,
      :website
    ]

    @type t :: %__MODULE__{
            id: String.t(),
            alias_name: String.t(),
            name: String.t(),
            description: String.t(),
            environments: %{svelte: boolean(), kit: boolean()},
            website: any()
          }

    # TODO: 引数が5個のバージョンも作る？てか、引数多すぎてみづらい
    @spec new(
            String.t(),
            String.t() | nil,
            String.t(),
            String.t(),
            %{svelte: boolean(), kit: boolean()},
            any()
          ) :: AdderConfigMetadata.t()
    def new(
          id,
          alias_name \\ nil,
          name,
          description,
          environments,
          website
        )
        when is_binary(id) and
               is_binary(name) and
               is_binary(description) do
      %__MODULE__{
        id: id,
        alias_name: if(alias_name, do: alias_name, else: name),
        name: name,
        description: description,
        environments: environments,
        website: website
      }
    end
  end

  defmodule PackageDefinition do
    defstruct [
      :name,
      :version,
      dev: false
    ]

    @type t :: %__MODULE__{
            name: String.t(),
            version: String.t(),
            dev: boolean()
          }

    @spec new(binary(), binary(), boolean()) :: Core.Adder.Config.PackageDefinition.t()
    def new(name, version, dev)
        when is_binary(name) and is_binary(version) and is_boolean(dev) do
      %__MODULE__{
        name: name,
        version: version,
        dev: dev
      }
    end
  end

  defstruct metadata: %{},
            options: %{},
            packages: [],
            files: []

  @type t :: %__MODULE__{
          metadata: AdderConfigMetadata.t(),
          options: any(),
          packages: [PackageDefinition.t()],
          files: [FileType.t()]
        }

  @spec define_adder_config(t()) :: t()
  def define_adder_config(config) do
    config
  end
end
