defmodule Pay1.Repo do
  use Ecto.Repo,
    otp_app: :pay1,
    adapter: Ecto.Adapters.Postgres
end
