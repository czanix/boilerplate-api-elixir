defmodule BoilerplateApiElixirWeb.Router do
  use BoilerplateApiElixirWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", BoilerplateApiElixirWeb do
    pipe_through :api
  end
end
