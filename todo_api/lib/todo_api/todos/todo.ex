# schema and changeset
defmodule TodoApi.Todos.Todo do
  use Ecto.Schema
  import Ecto.Changeset

    # @derive {Jason.Encoder,
    #        only: [:id, :title, :description, :completed, :inserted_at, :updated_at]}

  schema "todos" do
    field :title, :string
    field :description, :string
    field :completed, :boolean, default: false

    timestamps()
  end

  def changeset(todo, attrs) do
    todo
    |> cast(attrs, [:title, :description, :completed])
    |> validate_required([:title])
  end
end
