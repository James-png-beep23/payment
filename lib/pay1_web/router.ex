defmodule Pay1Web.Router do
  use Pay1Web, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {Pay1Web.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", Pay1Web do
    pipe_through :browser

    get "/", PageController, :home
    live "/catalogs", CatalogLive.Index, :index
    live "/catalogs/new", CatalogLive.Form, :new
    live "/catalogs/:id", CatalogLive.Show, :show
    live "/catalogs/:id/edit", CatalogLive.Form, :edit

  end

  scope "/api", Pay1Web do
    pipe_through :api

    post "/mpesa/callback", MpesaController, :callback
  end

  # Other scopes may use custom stacks.
  # scope "/api", Pay1Web do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:pay1, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: Pay1Web.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
