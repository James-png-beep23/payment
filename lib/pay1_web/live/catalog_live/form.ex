defmodule Pay1Web.CatalogLive.Form do
  use Pay1Web, :live_view

  alias Pay1.Context
  alias Pay1.Context.Catalog


  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    catalog = Context.get_catalog!(id)

    socket
    |> assign(:page_title, "Edit Catalog")
    |> assign(:catalog, catalog)
    |> assign(:form, to_form(Context.change_catalog(catalog)))
  end

  defp apply_action(socket, :new, _params) do
    catalog = %Catalog{}

    socket
    |> assign(:page_title, "New Catalog")
    |> assign(:catalog, catalog)
    |> assign(:form, to_form(Context.change_catalog(catalog)))
  end

  @impl true
  def handle_event("validate", %{"catalog" => catalog_params}, socket) do
    changeset = Context.change_catalog(socket.assigns.catalog, catalog_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"catalog" => catalog_params}, socket) do
    save_catalog(socket, socket.assigns.live_action, catalog_params)
  end

  defp save_catalog(socket, :edit, catalog_params) do
    case Context.update_catalog(socket.assigns.catalog, catalog_params) do
      {:ok, catalog} ->
        {:noreply,
         socket
         |> put_flash(:info, "Catalog updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, catalog))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_catalog(socket, :new, catalog_params) do
    case Context.create_catalog(catalog_params) do
      {:ok, catalog} ->
        {:noreply,
         socket
         |> put_flash(:info, "Catalog created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, catalog))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _catalog), do: ~p"/catalogs"
  defp return_path("show", catalog), do: ~p"/catalogs/#{catalog}"
end
