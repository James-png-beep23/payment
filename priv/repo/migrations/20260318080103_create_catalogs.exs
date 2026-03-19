defmodule Pay1.Repo.Migrations.CreateCatalogs do
  use Ecto.Migration

  def change do
    create table(:catalogs) do
      add :name, :string
      add :price, :string
      add :phone, :string

      timestamps(type: :utc_datetime)
    end
  end
end
