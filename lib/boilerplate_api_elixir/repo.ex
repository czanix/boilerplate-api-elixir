defmodule BoilerplateApiElixir.Repo do
  use Ecto.Repo,
    otp_app: :boilerplate_api_elixir,
    adapter: Ecto.Adapters.Postgres
end
