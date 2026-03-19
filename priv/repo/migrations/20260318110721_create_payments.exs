defmodule Pay1.Repo.Migrations.CreatePayments do
  use Ecto.Migration

   def change do
    create table(:payments) do
      add :checkout_request_id, :string, null: false
      add :merchant_request_id, :string
      add :phone, :string, null: false
      add :amount, :decimal, null: false
      add :status, :string, null: false
      add :receipt, :string
      add :result_desc, :string

      timestamps()
    end

    create unique_index(:payments, [:checkout_request_id])
  end
end
