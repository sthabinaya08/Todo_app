# business logic and context
defmodule TodoApi.Todos do
  import Ecto.Query, warn: false

  alias TodoApi.Repo
  alias TodoApi.Todos.Todo

  #Read: Get all the todos
  def list_todos do
    Repo.all(Todo)
  end

  #Read: Get one todo with primary key(id)
  def get_todo(id) do
    Repo.get(Todo, id)
  end

  def list_todos_by_status(completed) do
    import Ecto.Query

    Todo
    |> where([t], t.completed == ^completed)
    |> Repo.all()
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
