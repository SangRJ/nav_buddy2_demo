defmodule NavBuddy2DemoWeb.FeatureLive do
  @moduledoc """
  One LiveView behind every in-app nav path. It looks the path up in
  `NavBuddy2DemoWeb.Features` and explains what that nav entry demonstrates.
  """

  use NavBuddy2DemoWeb, :live_view

  alias NavBuddy2DemoWeb.Features

  @impl true
  def mount(_params, _session, socket), do: {:ok, assign(socket, :page, nil)}

  @impl true
  def handle_params(_params, uri, socket) do
    path = URI.parse(uri).path

    # The router only has routes for paths listed in Features, so this cannot be nil.
    page = Features.get(path) || raise ArgumentError, "no feature page for #{path}"

    {:noreply, socket |> assign(:page, page) |> assign(:page_title, page.title)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <article id="feature-page" class="space-y-6">
      <header class="space-y-2">
        <h1 class="text-3xl font-bold">{@page.title}</h1>

        <p class="text-lg text-base-content/70">{@page.feature}</p>
      </header>

      <p>{@page.description}</p>

      <section class="space-y-2">
        <h2 class="text-lg font-semibold">The nav definition</h2>
        <pre class="overflow-x-auto rounded-lg border border-base-300 bg-base-200 p-4 text-sm"><code><%= @page.snippet %></code></pre>
      </section>

      <section class="rounded-lg border border-base-300 bg-base-200 p-4 space-y-2">
        <h2 class="text-lg font-semibold">Current role</h2>

        <p>
          You are <strong id="current-role">{@current_user.role}</strong>
          with these permissions:
          <code class="text-sm">{Enum.join(@current_user.permissions, ", ")}</code>
        </p>

        <p class="text-sm text-base-content/70">
          Use the role switcher in the top bar to see how the nav changes.
        </p>
      </section>
    </article>
    """
  end
end
