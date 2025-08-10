defmodule StreamKit.Repo do
  use Ecto.Repo,
    otp_app: :stream_kit,
    adapter: Ecto.Adapters.Postgres
end
