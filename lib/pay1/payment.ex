defmodule Pay1.Payments do
  import Ecto.Query, warn: false
  alias Pay1.Repo
  alias Pay1.Payments.Payment

  def list_payments do
    Repo.all(Payment)
  end
end
