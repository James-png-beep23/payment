defmodule Pay1Web.PageController do
  use Pay1Web, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
