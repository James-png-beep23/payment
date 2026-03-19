defmodule Pay1.Context.Catalog do
  use Ecto.Schema
  import Ecto.Changeset

  schema "catalogs" do
    field :name, :string
    field :price, :string
    field :phone, :string
    field :paid, :boolean, default: false

    has_many :payments, Pay1.Payments.Payment

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(catalog, attrs) do
    catalog
    |> cast(attrs, [:name, :price, :phone])
    |> validate_required([:name, :price, :phone])
  end
end
