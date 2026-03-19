defmodule Pay1Web.CatalogLiveTest do
  use Pay1Web.ConnCase

  import Phoenix.LiveViewTest
  import Pay1.ContextFixtures

  @create_attrs %{name: "some name", price: "some price", phone: "some phone"}
  @update_attrs %{name: "some updated name", price: "some updated price", phone: "some updated phone"}
  @invalid_attrs %{name: nil, price: nil, phone: nil}
  defp create_catalog(_) do
    catalog = catalog_fixture()

    %{catalog: catalog}
  end

  describe "Index" do
    setup [:create_catalog]

    test "lists all catalogs", %{conn: conn, catalog: catalog} do
      {:ok, _index_live, html} = live(conn, ~p"/catalogs")

      assert html =~ "Listing Catalogs"
      assert html =~ catalog.name
    end

    test "saves new catalog", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/catalogs")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Catalog")
               |> render_click()
               |> follow_redirect(conn, ~p"/catalogs/new")

      assert render(form_live) =~ "New Catalog"

      assert form_live
             |> form("#catalog-form", catalog: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#catalog-form", catalog: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/catalogs")

      html = render(index_live)
      assert html =~ "Catalog created successfully"
      assert html =~ "some name"
    end

    test "updates catalog in listing", %{conn: conn, catalog: catalog} do
      {:ok, index_live, _html} = live(conn, ~p"/catalogs")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#catalogs-#{catalog.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/catalogs/#{catalog}/edit")

      assert render(form_live) =~ "Edit Catalog"

      assert form_live
             |> form("#catalog-form", catalog: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#catalog-form", catalog: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/catalogs")

      html = render(index_live)
      assert html =~ "Catalog updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes catalog in listing", %{conn: conn, catalog: catalog} do
      {:ok, index_live, _html} = live(conn, ~p"/catalogs")

      assert index_live |> element("#catalogs-#{catalog.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#catalogs-#{catalog.id}")
    end
  end

  describe "Show" do
    setup [:create_catalog]

    test "displays catalog", %{conn: conn, catalog: catalog} do
      {:ok, _show_live, html} = live(conn, ~p"/catalogs/#{catalog}")

      assert html =~ "Show Catalog"
      assert html =~ catalog.name
    end

    test "updates catalog and returns to show", %{conn: conn, catalog: catalog} do
      {:ok, show_live, _html} = live(conn, ~p"/catalogs/#{catalog}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/catalogs/#{catalog}/edit?return_to=show")

      assert render(form_live) =~ "Edit Catalog"

      assert form_live
             |> form("#catalog-form", catalog: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#catalog-form", catalog: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/catalogs/#{catalog}")

      html = render(show_live)
      assert html =~ "Catalog updated successfully"
      assert html =~ "some updated name"
    end
  end
end
