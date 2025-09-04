defmodule ShopWeb.ProductLive.Index do
  use ShopWeb, :live_view

  def render(assigns) do
    ~H"""
    <h1 class="text-2xl font-bold mb-4">Products List (LiveView)</h1>
    <ul>
      <%= for product <- @products do %>
        <li class="mb-2">
          <div>
            <strong><%= product.name %></strong> - $ <%= product.price %>
            <.icon name="hero-hand-thumb-up-mini" class="" />
            <.icon name="hero-hand-thumb-down-mini" class="" />
          </div>
        </li>
      <% end %>
    </ul>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    products = [
      %{id: "1", name: "Product 1", price: 100},
      %{id: "2", name: "Product 2", price: 200},
      %{id: "3", name: "Product 3", price: 300}
    ]

    {:ok,
     assign(socket,
       products: products,
       likes: products |> Enum.map(fn product -> {product.id, 0} end) |> Map.new(),
       dislikes: products |> Enum.map(fn product -> {product.id, 0} end) |> Map.new()
     )}
  end

  @impl true
  def handle_params(_params, _url, socket) do
    {:noreply, socket}
  end
end
