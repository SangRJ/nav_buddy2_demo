defmodule NavBuddy2Demo.NavPermissions do
  @moduledoc """
  Permission resolver registered in `config/config.exs`
  (`config :nav_buddy2, permission_resolver: ...`).

  A nav element with `permission: :x` is shown only when `can?/2` returns
  `true` for the current user.
  """

  @behaviour NavBuddy2.PermissionResolver

  @impl true
  def can?(%NavBuddy2Demo.User{permissions: permissions}, permission) do
    permission in permissions
  end

  def can?(_user, _permission), do: false
end
