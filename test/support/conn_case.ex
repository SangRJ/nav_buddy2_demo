defmodule NavBuddy2DemoWeb.ConnCase do
  @moduledoc """
  Test case for tests that need a connection. The demo has no database, so
  there is no sandbox to set up.
  """

  use ExUnit.CaseTemplate

  using do
    quote do
      # The default endpoint for testing
      @endpoint NavBuddy2DemoWeb.Endpoint

      use NavBuddy2DemoWeb, :verified_routes

      # Import conveniences for testing with connections
      import Plug.Conn
      import Phoenix.ConnTest
      import NavBuddy2DemoWeb.ConnCase
    end
  end

  setup _tags do
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
