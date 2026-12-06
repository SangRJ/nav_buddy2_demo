defmodule NavBuddy2DemoWeb.NavigationTest do
  use NavBuddy2DemoWeb.ConnCase

  import Phoenix.LiveViewTest

  # Visible text of every link and button inside the nav root.
  defp nav_texts(html) do
    html
    |> LazyHTML.from_fragment()
    |> LazyHTML.query("#nav-buddy2-root a, #nav-buddy2-root button")
    |> Enum.map(&(&1 |> LazyHTML.text() |> String.replace(~r/\s+/, " ") |> String.trim()))
  end

  defp has_text?(html, text), do: Enum.any?(nav_texts(html), &String.contains?(&1, text))

  defp labelled?(html, text) do
    html
    |> LazyHTML.from_fragment()
    |> LazyHTML.query("#nav-buddy2-root [aria-label]")
    |> Enum.any?(fn node ->
      node |> LazyHTML.attribute("aria-label") |> Enum.any?(&String.contains?(&1, text))
    end)
  end

  describe "roles" do
    test "admin sees Settings, Reports and Revenue", %{conn: conn} do
      {:ok, _view, html} = live(conn, "/")

      assert has_text?(html, "Settings") or labelled?(html, "Settings")
      assert has_text?(html, "Reports") or labelled?(html, "Reports")
      assert has_text?(html, "Revenue")
      assert has_text?(html, "Media library")
      assert has_text?(html, "Help center")
    end

    test "viewer sees Content but not Settings, Reports or Media library", %{conn: conn} do
      conn = init_test_session(conn, demo_role: "viewer")
      {:ok, _view, html} = live(conn, "/")

      assert has_text?(html, "Content") or labelled?(html, "Content")
      refute has_text?(html, "Settings") or labelled?(html, "Settings")
      refute has_text?(html, "Reports") or labelled?(html, "Reports")
      refute has_text?(html, "Media library")
      refute has_text?(html, "Revenue")
    end

    test "editor sees Reports but not Revenue or Settings", %{conn: conn} do
      conn = init_test_session(conn, demo_role: "editor")
      {:ok, _view, html} = live(conn, "/")

      assert has_text?(html, "Traffic")
      assert has_text?(html, "Media library")
      refute has_text?(html, "Revenue")
      refute has_text?(html, "Settings") or labelled?(html, "Settings")
    end

    test "an unknown role in the session falls back to admin", %{conn: conn} do
      conn = init_test_session(conn, demo_role: "root")
      {:ok, view, _html} = live(conn, "/help")

      assert render(view) =~ ~s(id="current-role")
      assert has_text?(render(view), "Revenue")
    end
  end

  describe "active page" do
    test "only the 2025 link is marked aria-current", %{conn: conn} do
      html = conn |> get("/projects/archived/2025") |> html_response(200)

      links =
        html
        |> LazyHTML.from_fragment()
        |> LazyHTML.query("#nav-buddy2-root a[aria-current=page]")

      assert Enum.count(links) > 0

      for link <- links do
        assert link |> LazyHTML.attribute("href") == ["/projects/archived/2025"]
        assert link |> LazyHTML.text() |> String.contains?("2025")
      end
    end

    test "a parent with its own link is not current on its children's pages", %{conn: conn} do
      {:ok, _view, html} = live(conn, "/content/editor/templates")

      current =
        html
        |> LazyHTML.from_fragment()
        |> LazyHTML.query("#nav-buddy2-root a[aria-current=page]")
        |> Enum.flat_map(&LazyHTML.attribute(&1, "href"))

      assert Enum.uniq(current) == ["/content/editor/templates"]
    end

    test "the dashboard link is exact and not active on other pages", %{conn: conn} do
      {:ok, _view, html} = live(conn, "/content/posts")

      current =
        html
        |> LazyHTML.from_fragment()
        |> LazyHTML.query("#nav-buddy2-root a[aria-current=page]")
        |> Enum.flat_map(&LazyHTML.attribute(&1, "href"))

      assert Enum.uniq(current) == ["/content/posts"]
    end
  end

  describe "pages" do
    test "page content is rendered exactly once", %{conn: conn} do
      {:ok, _view, html} = live(conn, "/content/drafts")

      assert html |> LazyHTML.from_fragment() |> LazyHTML.query("#feature-page") |> Enum.count() ==
               1

      assert html |> String.split("Text badge") |> length() == 2
    end

    test "every feature path has a route and renders", %{conn: conn} do
      for path <- NavBuddy2DemoWeb.Features.paths() do
        assert {:ok, _view, _html} = live(conn, path)
      end
    end

    test "an unknown path is a 404", %{conn: conn} do
      assert html_response(get(conn, "/no/such/page"), 404)
    end

    test "the landing page shows the current role", %{conn: conn} do
      conn = init_test_session(conn, demo_role: "editor")
      {:ok, _view, html} = live(conn, "/")

      assert html =~ "editor"
      assert html =~ "view_content, edit_content, view_reports"
    end
  end

  describe "role controller" do
    test "sets the session role and redirects to return_to", %{conn: conn} do
      conn = get(conn, "/demo/role/viewer?return_to=/content/posts")

      assert redirected_to(conn) == "/content/posts"
      assert get_session(conn, :demo_role) == "viewer"
    end

    test "defaults to / without return_to", %{conn: conn} do
      conn = get(conn, "/demo/role/editor")

      assert redirected_to(conn) == "/"
      assert get_session(conn, :demo_role) == "editor"
    end

    test "rejects unknown roles", %{conn: conn} do
      conn = get(conn, "/demo/role/superuser")

      assert html_response(conn, 404)
      assert get_session(conn, :demo_role) == nil
    end

    test "ignores return_to values that are not local paths", %{conn: conn} do
      for bad <- [
            "https://evil.example/",
            "//evil.example",
            "evil",
            "/" <> <<92>> <> "evil.example"
          ] do
        conn = get(build_conn(), "/demo/role/viewer", %{"return_to" => bad})
        assert redirected_to(conn) == "/"
      end

      assert conn
    end
  end

  describe "sign out" do
    test "flashes and redirects", %{conn: conn} do
      conn =
        conn
        |> init_test_session(%{})
        |> fetch_flash()
        |> delete("/demo/sign-out")

      assert redirected_to(conn) == "/"
      assert Phoenix.Flash.get(conn.assigns.flash, :info) =~ "Signed out (demo only"
    end
  end

  describe "no nav event handlers" do
    test "no LiveView handles nav_buddy2 events" do
      for module <- [NavBuddy2DemoWeb.RootLive, NavBuddy2DemoWeb.FeatureLive] do
        refute function_exported?(module, :handle_event, 3)
      end

      for path <- Path.wildcard("lib/**/*.ex") do
        refute File.read!(path) =~ "nav_buddy2:switch_sidebar"
      end
    end
  end
end
