defmodule NavBuddy2DemoWeb.Features do
  @moduledoc """
  What each page of the demo shows. `NavBuddy2DemoWeb.FeatureLive` renders
  the entry for the current path: a title, the nav feature it demonstrates, a
  short description and the `NavBuddy2.Item` definition to copy.
  """

  @pages %{
    "/projects/active" => %{
      title: "Active projects",
      feature: "Nested children",
      description:
        "Projects has no link of its own, so the whole row is a button that opens its children. Its submenu opens by itself when one of its children is the current page.",
      snippet: """
      %Item{
        label: "Projects",
        icon: "hero-folder",
        children: [
          %Item{label: "Active", to: "/projects/active"},
          %Item{label: "Archived", to: "/projects/archived"}
        ]
      }
      """
    },
    "/projects/archived" => %{
      title: "Archived projects",
      feature: "Children with a link of their own",
      description:
        "Archived is a link and has a child. The link and the toggle button are separate controls, so you can open the submenu without leaving the page. On /projects/archived/2025 it stays highlighted and open, but only the 2025 link is marked as the current page.",
      snippet: """
      %Item{
        label: "Archived",
        to: "/projects/archived",
        children: [%Item{label: "2025", to: "/projects/archived/2025"}]
      }
      """
    },
    "/projects/archived/2025" => %{
      title: "Archived in 2025",
      feature: "Deep children (three levels)",
      description:
        "This item is three levels deep: Projects, Archived, 2025. Only this link is marked with aria-current, and every ancestor is open and highlighted.",
      snippet: """
      %Item{label: "2025", to: "/projects/archived/2025"}
      """
    },
    "/content/posts" => %{
      title: "Posts",
      feature: "Numeric badge",
      description:
        "A badge shows a count or a short label next to the item. badge_class takes any daisyUI badge class.",
      snippet: """
      %Item{label: "Posts", to: "/content/posts", badge: 12, badge_class: "badge-primary"}
      """
    },
    "/content/drafts" => %{
      title: "Drafts",
      feature: "Text badge",
      description: "Badges can be text too. This one uses the secondary colour.",
      snippet: """
      %Item{label: "Drafts", to: "/content/drafts", badge: "New", badge_class: "badge-secondary"}
      """
    },
    "/content/media" => %{
      title: "Media library",
      feature: "Section permission",
      description:
        "The Editing section needs :edit_content. Viewers do not see the section, and so none of the items in it.",
      snippet: """
      %Section{
        title: "Editing",
        permission: :edit_content,
        items: [%Item{label: "Media library", to: "/content/media", icon: "hero-photo"}]
      }
      """
    },
    "/content/editor" => %{
      title: "Editor",
      feature: "open_by_default",
      description:
        "The Editor submenu starts open, even when you are on another page. Without open_by_default a submenu opens only when you are on a page below it.",
      snippet: """
      %Item{
        label: "Editor",
        to: "/content/editor",
        icon: "hero-pencil-square",
        open_by_default: true,
        children: [
          %Item{label: "Templates", to: "/content/editor/templates"},
          %Item{label: "Snippets", to: "/content/editor/snippets"}
        ]
      }
      """
    },
    "/content/editor/templates" => %{
      title: "Templates",
      feature: "Child of an open_by_default item",
      description: "A child item, one level below Editor.",
      snippet: """
      %Item{label: "Templates", to: "/content/editor/templates"}
      """
    },
    "/content/editor/snippets" => %{
      title: "Snippets",
      feature: "Child of an open_by_default item",
      description: "Another child of Editor.",
      snippet: """
      %Item{label: "Snippets", to: "/content/editor/snippets"}
      """
    },
    "/reports/traffic" => %{
      title: "Traffic",
      feature: "Sidebar permission",
      description:
        "The whole Reports sidebar needs :view_reports, so viewers get no Reports icon in the rail and no entry in the command palette.",
      snippet: """
      %Sidebar{
        id: :reports,
        title: "Reports",
        icon: "hero-chart-bar",
        permission: :view_reports,
        sections: [...]
      }
      """
    },
    "/reports/revenue" => %{
      title: "Revenue",
      feature: "Item permission",
      description:
        "Editors can open Reports but this single item needs :view_revenue, which only admins have.",
      snippet: """
      %Item{label: "Revenue", to: "/reports/revenue", permission: :view_revenue}
      """
    },
    "/help" => %{
      title: "Help center",
      feature: "Simple-link sidebar",
      description:
        "The Help sidebar has one section with one item, so the rail links straight to it instead of opening a panel.",
      snippet: """
      %Sidebar{
        id: :help,
        title: "Help",
        icon: "hero-question-mark-circle",
        position: :bottom,
        sections: [%Section{title: "Support", items: [%Item{label: "Help center", to: "/help"}]}]
      }
      """
    },
    "/settings/profile" => %{
      title: "Profile",
      feature: "Admin-only sidebar",
      description:
        "Settings needs :admin. Switch the role to editor or viewer and it disappears.",
      snippet: """
      %Sidebar{id: :settings, title: "Settings", icon: "hero-cog-6-tooth", permission: :admin, ...}
      """
    },
    "/settings/security" => %{
      title: "Security",
      feature: "Item icons",
      description: "Icons are plain \"hero-...\" strings, so Tailwind finds them in your source.",
      snippet: """
      %Item{label: "Security", to: "/settings/security", icon: "hero-shield-check"}
      """
    }
  }

  @doc "Every in-app path with a feature page, sorted."
  def paths, do: @pages |> Map.keys() |> Enum.sort()

  @doc "The page entry for a path, or `nil`."
  def get(path), do: Map.get(@pages, path)
end
