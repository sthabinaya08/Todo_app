defmodule TodoApiWeb.FallbackController do
  use TodoApiWeb, :controller

  alias TodoApiWeb.TodoJSON

  #handles missing records
  def call(conn, {:error, :not_found}) do
    conn
    |> put_status(:not_found)
    |> json(%{error: "Todo not found"})
  end

  #handles validation errors return HTTP 422
  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> put_view(json: TodoJSON)  #tells phoenix to use existing JSON rendering module for error response
    |> render(:error, changeset: changeset)
  end

end
