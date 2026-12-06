defmodule NavBuddy2DemoWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use NavBuddy2DemoWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders the app layout: the NavBuddy2 nav around the page content.

  Used as the `live_session` layout, so `current_user` and `current_path`
  come from `NavBuddy2DemoWeb.DemoUser` and `NavBuddy2.Hooks`.
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :current_user, :any, default: nil
  attr :current_path, :string, default: nil

  def app(assigns) do
    ~H"""
    <NavBuddy2.Nav.nav
      sidebars={NavBuddy2DemoWeb.Navigation.sidebars()}
      current_user={@current_user}
      current_path={@current_path}
      main_class="px-4 py-8 sm:px-6 lg:px-8"
    >
      <:brand>
        <span class="flex items-center gap-2">
          <img src={~p"/images/logo.svg"} alt="" class="size-6" />
          <span class="font-semibold">NavBuddy2</span>
        </span>
      </:brand>

      <:header_actions>
        <.role_switcher current_user={@current_user} current_path={@current_path} />
        <.theme_toggle />
      </:header_actions>

      <:user_menu>
        <div :if={@current_user} class="flex items-center gap-2">
          <span
            class="grid size-8 place-items-center rounded-full bg-primary text-xs font-bold text-primary-content"
            aria-hidden="true"
          >
            {NavBuddy2Demo.User.initials(@current_user)}
          </span>
          <span class="hidden text-sm font-medium xl:inline">{@current_user.name}</span>
        </div>
      </:user_menu>

      <div class="mx-auto max-w-4xl space-y-4">
        <.flash_group flash={@flash} />
        {@inner_content}
      </div>
    </NavBuddy2.Nav.nav>
    """
  end

  @doc """
  Switches the demo role. Each link is a plain GET to the role controller,
  which stores the role in the session and comes back to the current page.
  """
  attr :current_user, :any, default: nil
  attr :current_path, :string, default: nil

  def role_switcher(assigns) do
    assigns = assign(assigns, :roles, NavBuddy2Demo.User.roles())

    ~H"""
    <details class="dropdown dropdown-end">
      <summary class="btn btn-sm btn-ghost gap-1">
        Role: <strong>{@current_user && @current_user.role}</strong>
        <.icon name="hero-chevron-down-micro" class="size-4" />
      </summary>
      <ul class="menu dropdown-content z-50 mt-2 w-40 rounded-box border border-base-300 bg-base-100 p-2 shadow-lg">
        <li :for={role <- @roles}>
          <.link
            href={~p"/demo/role/#{role}?#{[return_to: @current_path || "/"]}"}
            class={@current_user && @current_user.role == role && "menu-active"}
          >
            {String.capitalize(role)}
          </.link>
        </li>
      </ul>
    </details>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 transition-[left]" />

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>

      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
