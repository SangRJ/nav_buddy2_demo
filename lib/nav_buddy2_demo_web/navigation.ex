defmodule NavBuddy2DemoWeb.Navigation do
  @moduledoc """
  The demo's navigation tree: a "kitchen sink" that uses every nav_buddy2
  feature. Icons are plain strings ("hero-...") so Tailwind can see them.

  `NavBuddy2DemoWeb.Features` explains, page by page, what each entry shows.
  """

  alias NavBuddy2.{Item, Section, Sidebar}

  def sidebars do
    [home(), content(), reports(), help(), settings()]
  end

  defp home do
    %Sidebar{
      id: :home,
      title: "Home",
      icon: "hero-home",
      position: :top,
      sections: [
        %Section{
          title: "Overview",
          items: [
            %Item{label: "Dashboard", icon: "hero-squares-2x2", to: "/", exact: true},
            %Item{
              label: "Projects",
              icon: "hero-folder",
              children: [
                %Item{label: "Active", to: "/projects/active"},
                %Item{
                  label: "Archived",
                  to: "/projects/archived",
                  children: [%Item{label: "2025", to: "/projects/archived/2025"}]
                }
              ]
            }
          ]
        }
      ]
    }
  end

  defp content do
    %Sidebar{
      id: :content,
      title: "Content",
      icon: "hero-document-text",
      position: :top,
      permission: :view_content,
      sections: [
        %Section{
          title: "Publishing",
          items: [
            %Item{label: "Posts", to: "/content/posts", badge: 12, badge_class: "badge-primary"},
            %Item{
              label: "Drafts",
              to: "/content/drafts",
              badge: "New",
              badge_class: "badge-secondary"
            }
          ]
        },
        %Section{
          title: "Editing",
          permission: :edit_content,
          items: [
            %Item{label: "Media library", to: "/content/media", icon: "hero-photo"},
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
          ]
        }
      ]
    }
  end

  defp reports do
    %Sidebar{
      id: :reports,
      title: "Reports",
      icon: "hero-chart-bar",
      position: :top,
      permission: :view_reports,
      sections: [
        %Section{
          title: "Analytics",
          items: [
            %Item{label: "Traffic", to: "/reports/traffic"},
            %Item{label: "Revenue", to: "/reports/revenue", permission: :view_revenue}
          ]
        }
      ]
    }
  end

  defp help do
    %Sidebar{
      id: :help,
      title: "Help",
      icon: "hero-question-mark-circle",
      position: :bottom,
      sections: [
        %Section{title: "Support", items: [%Item{label: "Help center", to: "/help"}]}
      ]
    }
  end

  defp settings do
    %Sidebar{
      id: :settings,
      title: "Settings",
      icon: "hero-cog-6-tooth",
      position: :bottom,
      permission: :admin,
      sections: [
        %Section{
          title: "Account",
          items: [
            %Item{label: "Profile", to: "/settings/profile", icon: "hero-user"},
            %Item{label: "Security", to: "/settings/security", icon: "hero-shield-check"}
          ]
        },
        %Section{
          title: "Links",
          items: [
            %Item{
              label: "LiveView docs",
              to: "https://hexdocs.pm/phoenix_live_view",
              target: "_blank",
              icon: "hero-arrow-top-right-on-square"
            },
            %Item{
              label: "Sign out (demo)",
              to: "/demo/sign-out",
              method: :delete,
              icon: "hero-arrow-left-start-on-rectangle"
            }
          ]
        }
      ]
    }
  end
end
