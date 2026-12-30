# business logic and context
defmodule TodoApi.Todos do
  import Ecto.Query, warn: false

  alias TodoApi.Repo
  alias TodoApi.Todos.Todo

  #Read: Get all the todos
  # def list_todos do
  #   Todo
  #   |> order_by(desc: :inserted_at) #adds a sorting condition to the query, ordering the results by the inserted_at field in descending order.
  #   |>Repo.all()
  # end

  # def list_todos_paginated(page, page_size) do
  #   offset_value = (page - 1) * page_size
  #   Todo
  #     |> order_by(desc: :inserted_at)
  #     |> limit(^page_size)
  #     |> offset(^offset_value)
  #     |> Repo.all()
  # end

  # def list_todos_by_status(completed) do
  #   Todo
  #   |> where([t], t.completed == ^completed)
  #   |> Repo.all()
  # end

  def list_todos(opts \\ []) do
    page = Keyword.get(opts, :page, 1)
    per_page = Keyword.get(opts, :per_page, 10)
    completed = Keyword.get(opts, :completed)

    Todo
    |> maybe_filter_completed(completed)
    |> order_by(desc: :inserted_at)
    |> limit(^per_page)
    |> offset(^((page - 1) * per_page))
    |> Repo.all()
  end

  defp maybe_filter_completed(query, nil), do: query

  defp maybe_filter_completed(query, completed) do
    where(query, [t], t.completed == ^completed)
  end

  #Read: Get one todo with primary key(id)
  def get_todo(id) do
    Repo.get(Todo, id)
  end

  #Create a todo
  def create_todo(attrs) do
    %Todo{}
    |> Todo.changeset(attrs)
    |> Repo.insert()
  end

  #Update a todo
  def update_todo(%Todo{} = todo, attrs) do
    todo
    |> Todo.changeset(attrs)
    |> Repo.update()
  end

  #Delete a todo
  def delete_todo(%Todo{} = todo) do
    Repo.delete(todo)
  end
end
