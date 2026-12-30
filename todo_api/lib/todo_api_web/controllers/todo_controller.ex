defmodule TodoApiWeb.TodoController do
  use TodoApiWeb, :controller

  alias TodoApi.Todos

  action_fallback TodoApiWeb.FallbackController

  # def index(conn, params) do
  #   todos =
  #     case params do
  #       %{"completed" => "true"} ->
  #         Todos.list_todos_by_status(true)

  #       %{"completed" => "false"} ->
  #         Todos.list_todos_by_status(false)

  #       _ ->
  #         Todos.list_todos()
  #     end
  #   # json(conn, todos)
  #   render(conn, :index, todos: todos)
  #   #Using render, Phoenix looks for the corresponding JSON rendering module, TodoApiWeb.TodoJSON, and calls its index/1 function.
  #   #The third argument supplies the data to that function.
  # end

  def index(conn, params) do
    page = parse_positive_integer(params["page"], 1)
    per_page = parse_positive_integer(params["per_page"], 10)

    completed =
      case params["completed"] do
        "true" -> true
        "false" -> false
        _ -> nil
      end

    todos =
      Todos.list_todos(
        page: page,
        per_page: per_page,
        completed: completed
      )

    render(conn, :index, todos: todos)
  end

  defp parse_positive_integer(value, default) do
    case Integer.parse(value || "") do
      {number, ""} when number > 0 -> number
      _ -> default
    end
  end

  def create(conn, %{"todo" => todo_params}) do
    case Todos.create_todo(todo_params) do
      {:ok, todo} ->
        conn
        |> put_status(:created)  #sets the response status to 201
        # |> json(todo)  #sends the created todo as json
        |> render(:show, todo: todo)
      {:error, changeset} ->
        {:error, changeset}  #fallback controller handles validation error response
    end
  end

  def show(conn, %{"id" => id}) do
    case Todos.get_todo(id) do
      nil ->
        # conn
        # |> put_status(:not_found)
        # |> json(%{error: "Todo not found"})
        {:error, :not_found}  #phoenix passes this to FallbackController.call/2

      todo ->
        # json(conn,todo)
        render(conn, :show, todo: todo)
    end
  end

  def update(conn, %{"id" => id, "todo" => todo_params}) do
    case Todos.get_todo(id) do
      nil ->
        {:error, :not_found}

      todo ->
        case Todos.update_todo(todo, todo_params) do
          {:ok, updated_todo} ->
            # json(conn, updated_todo)
            render(conn, :show, todo: updated_todo)

          {:error, changeset} ->
            {:error, changeset}
        end
    end
  end

  def delete(conn, %{"id" => id}) do
    case Todos.get_todo(id) do
      nil ->
        {:error, :not_found}

      todo ->
        case Todos.delete_todo(todo) do
          {:ok, _deleted_todo} ->
            send_resp(conn, :no_content, "")  #sends an Http 204 no content response

          {:error, changeset} ->
            {:error, changeset}
        end
    end
  end
end
