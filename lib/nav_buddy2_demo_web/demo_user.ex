defmodule NavBuddy2DemoWeb.DemoUser do
  @moduledoc """
  `on_mount` hook that assigns `@current_user` from the `demo_role` session
  value ("admin" by default, "editor" or "viewer"). In a real app this is
  where you would load the signed-in user.
  """

  import Phoenix.Component, only: [assign: 3]

  def on_mount(:default, _params, session, socket) do
    role = session["demo_role"]
    {:cont, assign(socket, :current_user, NavBuddy2Demo.User.for_role(role))}
  end
end
