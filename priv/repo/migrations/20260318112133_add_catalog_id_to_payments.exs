defmodule Pay1.Repo.Migrations.AddCatalogIdToPayments do
  use Ecto.Migration

 def change do
  alter table(:payments) do
    add :catalog_id, references(:catalogs, on_delete: :nothing)
  end

  create index(:payments, [:catalog_id])
end
end
