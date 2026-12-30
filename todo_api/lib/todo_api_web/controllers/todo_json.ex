#this formats JSON responses and validation-error responses.

defmodule TodoApiWeb.TodoJSON do

  # index function receives a map containing todos.
  # The for expression iterates through the list and calls data/1 for each todo.
  def index(%{todos: todos}) do
    %{data: for(todo <- todos, do: data(todo))}
  end

  #show/1 function formats a single todo instead of a list.
  def show(%{todo: todo}) do
    %{data: data(todo)}
  end

  #response formatting (validation-error responses)
  def error(%{changeset: changeset}) do
    %{
      errors:
        Ecto.Changeset.traverse_errors(
          changeset,
          fn {msg, _opts} -> msg end
        )
    }
  end

  # data/1 is a private function that controls exactly which fields are exposed in the API response.
  # here we are returning a map, not the entire Ecto struct.
  defp data(todo) do
    %{
      id: todo.id,
      title: todo.title,
      description: todo.description,
      completed: todo.completed,
      inserted_at: todo.inserted_at,
      updated_at: todo.updated_at
    }
  end


end
