defmodule NavBuddy2DemoWeb.Router do
  use NavBuddy2DemoWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {NavBuddy2DemoWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", NavBuddy2DemoWeb do
    pipe_through :browser

    live_session :default,
      on_mount: [NavBuddy2.Hooks, NavBuddy2DemoWeb.DemoUser],
      layout: {NavBuddy2DemoWeb.Layouts, :app} do
      live "/", RootLive

      # Every in-app nav path has an explicit route (see NavBuddy2DemoWeb.Features).
      live "/projects/active", FeatureLive
      live "/projects/archived", FeatureLive
      live "/projects/archived/2025", FeatureLive
      live "/content/posts", FeatureLive
      live "/content/drafts", FeatureLive
      live "/content/media", FeatureLive
      live "/content/editor", FeatureLive
      live "/content/editor/templates", FeatureLive
      live "/content/editor/snippets", FeatureLive
      live "/reports/traffic", FeatureLive
      live "/reports/revenue", FeatureLive
      live "/help", FeatureLive
      live "/settings/profile", FeatureLive
      live "/settings/security", FeatureLive
    end
  end

  scope "/demo", NavBuddy2DemoWeb do
    pipe_through :browser

    get "/role/:role", DemoController, :role
    delete "/sign-out", DemoController, :sign_out
  end

  # Other scopes may use custom stacks.
  # scope "/api", NavBuddy2DemoWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and LiveDashboard in development
  if Application.compile_env(:nav_buddy2_demo, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: NavBuddy2DemoWeb.Telemetry
    end
  end
end
