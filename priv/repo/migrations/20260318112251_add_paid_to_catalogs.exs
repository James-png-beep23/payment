defmodule Pay1.Repo.Migrations.AddPaidToCatalogs do
  use Ecto.Migration

  def change do
  alter table(:catalogs) do
    add :paid, :boolean, default: false
  end
end
end
