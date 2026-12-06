defmodule NavBuddy2DemoWeb.DemoController do
  @moduledoc """
  Demo-only endpoints: switch the demo role and a fake sign-out that shows
  how a `method: :delete` nav item behaves.
  """

  use NavBuddy2DemoWeb, :controller

  def role(conn, %{"role" => role} = params) do
    if role in NavBuddy2Demo.User.roles() do
      conn
      |> put_session(:demo_role, role)
      |> redirect(to: return_to(params))
    else
      conn
      |> put_status(:not_found)
      |> put_view(html: NavBuddy2DemoWeb.ErrorHTML)
      |> render(:"404")
    end
  end

  def sign_out(conn, _params) do
    conn
    |> put_flash(:info, "Signed out (demo only: nothing happened)")
    |> redirect(to: "/")
  end

  # Only local paths are accepted, so the redirect cannot leave the app.
  defp return_to(%{"return_to" => "/" <> _ = path}) do
    if String.starts_with?(path, "//") or String.contains?(path, "\\"), do: "/", else: path
  end

  defp return_to(_params), do: "/"
end
