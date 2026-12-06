defmodule NavBuddy2DemoWeb.RootLive do
  @moduledoc """
  The landing page: what nav_buddy2 does, what to try in the demo and the
  0.4.0 setup in five short snippets.
  """

  use NavBuddy2DemoWeb, :live_view

  @features [
    %{
      icon: "hero-view-columns",
      title: "Icon rail and panel",
      text:
        "One icon per sidebar and a detail panel with sections, children, badges and a filter."
    },
    %{
      icon: "hero-bars-3",
      title: "Horizontal layout",
      text: "Switch to a top bar with dropdown menus from the layout button in the top bar."
    },
    %{
      icon: "hero-device-phone-mobile",
      title: "Mobile drawer",
      text: "On small screens the nav becomes a top bar with a slide-out drawer."
    },
    %{
      icon: "hero-command-line",
      title: "Command palette",
      text: "Press Ctrl+K (or Cmd+K on a Mac) to search every page you are allowed to see."
    },
    %{
      icon: "hero-shield-check",
      title: "Permission aware",
      text:
        "Permissions on a sidebar, a section or an item hide what the user may not see. Switch role to try it."
    },
    %{
      icon: "hero-squares-plus",
      title: "Deep children",
      text:
        "Items can have children, and children can have children. Open Projects to see three levels."
    }
  ]

  @snippets [
    %{
      file: "lib/my_app_web/router.ex",
      code: """
      live_session :default,
        on_mount: [NavBuddy2.Hooks, MyAppWeb.CurrentUser],
        layout: {MyAppWeb.Layouts, :app} do
        live "/", HomeLive
      end
      """
    },
    %{
      file: "lib/my_app_web/components/layouts.ex",
      code: """
      attr :current_user, :any, default: nil
      attr :current_path, :string, default: nil

      def app(assigns) do
        ~H\"\"\"
        <NavBuddy2.Nav.nav
          sidebars={MyAppWeb.Navigation.sidebars()}
          current_user={@current_user}
          current_path={@current_path}
        >
          <:brand>My app</:brand>
          <:header_actions>...</:header_actions>
          <:user_menu>...</:user_menu>

          <%= @inner_content %>
        </NavBuddy2.Nav.nav>
        \"\"\"
      end
      """
    },
    %{
      file: "assets/css/app.css",
      code: """
      @import "tailwindcss" source(none);
      @import "nav_buddy2";
      """
    },
    %{
      file: "assets/js/app.js",
      code: """
      import Alpine from "alpinejs"
      import NavBuddy2, {liveSocketDom} from "nav_buddy2"

      Alpine.plugin(NavBuddy2)
      window.Alpine = Alpine
      Alpine.start()

      const liveSocket = new LiveSocket("/live", Socket, {
        params: {_csrf_token: csrfToken},
        dom: liveSocketDom()
      })
      """
    },
    %{
      file: "config/config.exs",
      code: """
      config :nav_buddy2, permission_resolver: MyApp.NavPermissions
      """
    }
  ]

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Home")
     |> assign(:features, @features)
     |> assign(:snippets, @snippets)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div id="landing" class="space-y-12">
      <header class="space-y-3 pt-6 text-center">
        <h1 class="text-5xl font-bold">NavBuddy2</h1>
        <p class="text-2xl text-base-content/70">
          Permission-aware navigation for Phoenix LiveView.
        </p>
        <p class="mx-auto max-w-2xl text-base-content/60">
          Describe your navigation once as data. NavBuddy2 renders it as a sidebar, a top bar, a mobile drawer and a command palette, styled with daisyUI.
        </p>
      </header>

      <section class="grid gap-4 md:grid-cols-2 lg:grid-cols-3" aria-label="Features">
        <div :for={feature <- @features} class="card bg-base-200 p-5 space-y-2">
          <div class="flex items-center gap-3">
            <.icon name={feature.icon} class="size-6 text-primary" />
            <h2 class="text-lg font-semibold">{feature.title}</h2>
          </div>
          <p class="text-base-content/70">{feature.text}</p>
        </div>
      </section>

      <section class="card bg-base-200 p-6 space-y-3">
        <h2 class="text-2xl font-bold">Try it out</h2>
        <ul class="list-disc space-y-2 pl-5 text-base-content/70">
          <li>
            Use the <strong>role switcher</strong>
            in the top bar. Admins see everything, editors lose Revenue and Settings, viewers also lose Reports and the Editing section.
          </li>
          <li>
            Open <strong>Projects</strong>
            in the Home sidebar and follow it three levels down to 2025.
          </li>
          <li>
            Look at <strong>Content</strong>
            for badges, a section with its own permission and an Editor submenu that starts open.
          </li>
          <li>
            <strong>Help</strong>
            is a sidebar with a single link, so its rail icon links straight to the page.
          </li>
          <li>
            <strong>Settings</strong>
            has an external link that opens in a new tab and a sign out item that sends a DELETE request.
          </li>
        </ul>
        <p>
          You are <strong>{@current_user.role}</strong>
          with these permissions:
          <code class="text-sm">{Enum.join(@current_user.permissions, ", ")}</code>
        </p>
      </section>

      <section class="space-y-4">
        <h2 class="text-2xl font-bold">Setup in five snippets</h2>
        <p class="text-base-content/70">
          The same setup this demo uses. The library README has the full guide.
        </p>
        <div :for={snippet <- @snippets} class="space-y-1">
          <h3 class="font-mono text-sm text-base-content/70">{snippet.file}</h3>
          <pre class="overflow-x-auto rounded-lg border border-base-300 bg-base-200 p-4 text-sm"><code><%= snippet.code %></code></pre>
        </div>
      </section>

      <section class="flex flex-wrap justify-center gap-4 pb-8">
        <a
          href="https://hexdocs.pm/nav_buddy2"
          class="btn btn-primary"
          target="_blank"
          rel="noopener noreferrer"
        >
          <.icon name="hero-book-open" class="size-5" /> Read the docs
        </a>
        <a
          href="https://hex.pm/packages/nav_buddy2"
          class="btn btn-outline"
          target="_blank"
          rel="noopener noreferrer"
        >
          <.icon name="hero-cube" class="size-5" /> View on Hex.pm
        </a>
      </section>
    </div>
    """
  end
end
