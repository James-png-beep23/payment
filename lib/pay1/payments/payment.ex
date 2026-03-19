defmodule Pay1.Payments.Payment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "payments" do
      field :checkout_request_id, :string
      field :merchant_request_id, :string
      field :phone, :string
      field :amount, :decimal
      field :status, :string
      field :receipt, :string
      field :result_desc, :string

      belongs_to :catalog, Pay1.Catalogs.Catalog

    timestamps()
  end

  @doc false
  def changeset(payment, attrs) do
    payment
    |> cast(attrs, [:checkout_request_id, :merchant_request_id, :phone, :amount, :status, :receipt, :result_desc])
    |> validate_required([:checkout_request_id, :phone, :amount, :status])
  end
end
