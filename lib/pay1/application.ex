defmodule Pay1.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Pay1Web.Telemetry,
      Pay1.Repo,
      {DNSCluster, query: Application.get_env(:pay1, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Pay1.PubSub},
      # Start a worker by calling: Pay1.Worker.start_link(arg)
      # {Pay1.Worker, arg},
      # Start to serve requests, typically the last entry
      Pay1Web.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Pay1.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    Pay1Web.Endpoint.config_change(changed, removed)
    :ok
  end
end
