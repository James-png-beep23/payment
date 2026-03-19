defmodule Pay1.ContextTest do
  use Pay1.DataCase

  alias Pay1.Context

  describe "catalogs" do
    alias Pay1.Context.Catalog

    import Pay1.ContextFixtures

    @invalid_attrs %{name: nil, price: nil, phone: nil}

    test "list_catalogs/0 returns all catalogs" do
      catalog = catalog_fixture()
      assert Context.list_catalogs() == [catalog]
    end

    test "get_catalog!/1 returns the catalog with given id" do
      catalog = catalog_fixture()
      assert Context.get_catalog!(catalog.id) == catalog
    end

    test "create_catalog/1 with valid data creates a catalog" do
      valid_attrs = %{name: "some name", price: "some price", phone: "some phone"}

      assert {:ok, %Catalog{} = catalog} = Context.create_catalog(valid_attrs)
      assert catalog.name == "some name"
      assert catalog.price == "some price"
      assert catalog.phone == "some phone"
    end

    test "create_catalog/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Context.create_catalog(@invalid_attrs)
    end

    test "update_catalog/2 with valid data updates the catalog" do
      catalog = catalog_fixture()
      update_attrs = %{name: "some updated name", price: "some updated price", phone: "some updated phone"}

      assert {:ok, %Catalog{} = catalog} = Context.update_catalog(catalog, update_attrs)
      assert catalog.name == "some updated name"
      assert catalog.price == "some updated price"
      assert catalog.phone == "some updated phone"
    end

    test "update_catalog/2 with invalid data returns error changeset" do
      catalog = catalog_fixture()
      assert {:error, %Ecto.Changeset{}} = Context.update_catalog(catalog, @invalid_attrs)
      assert catalog == Context.get_catalog!(catalog.id)
    end

    test "delete_catalog/1 deletes the catalog" do
      catalog = catalog_fixture()
      assert {:ok, %Catalog{}} = Context.delete_catalog(catalog)
      assert_raise Ecto.NoResultsError, fn -> Context.get_catalog!(catalog.id) end
    end

    test "change_catalog/1 returns a catalog changeset" do
      catalog = catalog_fixture()
      assert %Ecto.Changeset{} = Context.change_catalog(catalog)
    end
  end
end
