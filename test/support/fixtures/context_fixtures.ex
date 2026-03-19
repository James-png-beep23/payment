defmodule Pay1.ContextFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Pay1.Context` context.
  """

  @doc """
  Generate a catalog.
  """
  def catalog_fixture(attrs \\ %{}) do
    {:ok, catalog} =
      attrs
      |> Enum.into(%{
        name: "some name",
        phone: "some phone",
        price: "some price"
      })
      |> Pay1.Context.create_catalog()

    catalog
  end
end
