defmodule Pay1Web.CatalogLive.Index do
  use Pay1Web, :live_view

  alias Pay1.Context
 



  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Catalogs")
     |> stream(:catalogs, list_catalogs())}
  end





  @impl true
  @spec handle_event(<<_::48>>, map(), Phoenix.LiveView.Socket.t()) ::
          {:noreply, Phoenix.LiveView.Socket.t()}
  def handle_event("delete", %{"id" => id}, socket) do
    catalog = Context.get_catalog!(id)
    {:ok, _} = Context.delete_catalog(catalog)

    {:noreply, stream_delete(socket, :catalogs, catalog)}
  end

  defp list_catalogs() do
    Context.list_catalogs()
  end
end
