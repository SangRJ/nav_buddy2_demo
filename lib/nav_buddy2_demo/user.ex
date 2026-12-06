defmodule NavBuddy2Demo.User do
  @moduledoc """
  The demo's stand-in for a signed-in user.

  There is no database: the user is built from the `demo_role` session value
  (see `NavBuddy2DemoWeb.DemoUser`). Each role maps to a fixed list of
  permissions, which `NavBuddy2Demo.NavPermissions` checks.
  """

  @roles ~w(admin editor viewer)

  @permissions %{
    "admin" => [:view_content, :edit_content, :view_reports, :view_revenue, :admin],
    "editor" => [:view_content, :edit_content, :view_reports],
    "viewer" => [:view_content]
  }

  defstruct [:name, role: "viewer", permissions: []]

  @type t :: %__MODULE__{name: String.t(), role: String.t(), permissions: [atom()]}

  @doc "The role names the demo knows."
  @spec roles() :: [String.t()]
  def roles, do: @roles

  @doc "Builds the demo user for a role. Unknown roles fall back to `admin`."
  @spec for_role(term()) :: t()
  def for_role(role) when role in @roles do
    %__MODULE__{
      name: "Demo " <> String.capitalize(role),
      role: role,
      permissions: Map.fetch!(@permissions, role)
    }
  end

  def for_role(_other), do: for_role("admin")

  @doc "Two-letter initials for the avatar."
  @spec initials(t()) :: String.t()
  def initials(%__MODULE__{name: name}) do
    name
    |> String.split()
    |> Enum.map(&String.first/1)
    |> Enum.join()
    |> String.upcase()
  end
end
