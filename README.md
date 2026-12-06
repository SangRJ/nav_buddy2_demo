# NavBuddy2 Demo

The reference integration for [nav_buddy2](https://hex.pm/packages/nav_buddy2) 0.4.0, a permission-aware navigation component for Phoenix LiveView. Copy from this app when you set up your own.

## What the demo shows

One navigation tree (`lib/nav_buddy2_demo_web/navigation.ex`) that uses every feature:

- sidebars in the icon rail, sections, and items with icons
- children three levels deep (Home > Projects > Archived > 2025)
- badges (number and text) with daisyUI badge classes
- permissions on a sidebar, a section and a single item
- `open_by_default` (Content > Editor)
- a sidebar with a single link (Help), where the rail links straight to the page
- an external link with `target: "_blank"` and a `method: :delete` link (Settings > Links)
- the layout switcher (sidebar or horizontal), the collapsible panel, the mobile drawer and the command palette (Ctrl+K or Cmd+K)

Every nav path has a page that explains what the entry demonstrates and shows its `NavBuddy2.Item` definition to copy (`lib/nav_buddy2_demo_web/features.ex`).

## Run it

You need Elixir 1.15 or newer and Node.js. There is no database and no other service.

```
mix setup
mix phx.server
```

Open [localhost:4000](http://localhost:4000). `mix setup` installs the Elixir dependencies, downloads the Tailwind and esbuild binaries, runs `npm install` in `assets/` (Alpine.js) and builds the assets. On Windows, `mix` cannot start `npm.cmd` from an alias: run `npm install --prefix assets` yourself, then `mix assets.build`.

Run the tests with `mix test`.

## Roles

The demo has no login. Pick a role with the role switcher in the top bar (or open `/demo/role/admin`, `/demo/role/editor` or `/demo/role/viewer`). The role is kept in the session.

| Role | Permissions | What the nav hides |
| :--- | :--- | :--- |
| admin (default) | view_content, edit_content, view_reports, view_revenue, admin | nothing |
| editor | view_content, edit_content, view_reports | Revenue, Settings |
| viewer | view_content | Editing section, Reports, Settings |

The nav only hides links. It is not access control: in a real app, also check permissions in your LiveViews and controllers (here, every page is open to every role).

## The library dependency

The demo depends on the sibling checkout, so clone both repositories next to each other:

```
projects/
  nav_buddy2/
  nav_buddy2_demo/
```

`mix.exs` has `{:nav_buddy2, path: "../nav_buddy2"}`, and `config/config.exs` adds the parent directory to `NODE_PATH` so that `import "nav_buddy2"` and `@import "nav_buddy2"` find the library's JavaScript and CSS there.

Once 0.4.0 is on Hex, switch to `{:nav_buddy2, "~> 0.4.0"}` in `mix.exs` and drop the last `NODE_PATH` entry in `config/config.exs`.

## Integration recap

1. Add the dependency and `config :nav_buddy2, permission_resolver: MyApp.NavPermissions` (`lib/nav_buddy2_demo/nav_permissions.ex`).
2. Describe your navigation as data (`lib/nav_buddy2_demo_web/navigation.ex`).
3. Add `NavBuddy2.Hooks` to your `live_session` `on_mount` list, and assign `@current_user` yourself (`lib/nav_buddy2_demo_web/demo_user.ex`, `router.ex`).
4. Render `<NavBuddy2.Nav.nav>` in your layout with `current_user` and `current_path` (`components/layouts.ex`).
5. Add `@import "nav_buddy2";` to `assets/css/app.css` after the Tailwind import.
6. Register the Alpine plugin and pass `liveSocketDom()` to the LiveSocket in `assets/js/app.js`, with `alpinejs` in `assets/package.json`.

No LiveView needs `handle_event` clauses for the nav. The [library README](https://github.com/SangRJ/nav_buddy2#readme) has the full guide, all options and the slots.
