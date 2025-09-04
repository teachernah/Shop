defmodule ShopWeb.ProductController do
  use ShopWeb, :controller


  def index(conn, _params) do
    render(conn, :index, products: [
      %{id: "1", name: "Product 1", price: 100},
      %{id: "2", name: "Product 2", price: 200},
      %{id: "3", name: "Product 3", price: 300}
    ])
  end

  def show(conn, %{"id" => id}) do
    render(conn, :show, id: id)
  end
end
