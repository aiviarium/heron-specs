# Extending {#extending}

The generator is a set of parts a package can restyle, replace or add to, configured
once per tree by `std/docs`.

<term id="docs_block">
A tree's `docs { … }` block from `std/docs`: its [theme package](#tools.docs.extending.theme_package), its
`depth`, the `lenses` its site builds, a `layout` per group of sections and its `slot`
nodes.
</term>

<term id="theme_package">
A package of design tokens, fonts, logo and CSS, `npm:<name>@<major>` found in a
`node_modules` folder at or above the file naming it, or a folder. Its
`heron-theme.json` lists a token file in the format of the design system's `tokens.json`, its font faces, its
logo, the logo's version for the light theme, whether the logo holds the site's name, as a lockup does, and its stylesheets.
</term>

<rule id="theme_layer" refs="system.docs_generator">
<must>compose a [theme package](#tools.docs.extending.theme_package) into `_assets/theme/theme.css` in `@layer theme`, after the built-in theme in `@layer heron`, copy its fonts and logos beside it, and show its logo in place of the top bar's mark, its light version in the light theme where it has one, with the site's title beside it, or for screen readers alone where the logo holds the name</must>
<then>a theme changes the look without touching structure</then>
</rule>

<rule id="layouts_per_section" refs="system.docs_generator">
<must>give the sections a `layout` names, and the pages below them, that layout: `docs` (the default), `api` (the page joins the API reference), `changelog` (each child section is an entry on one page, in the order written) or `landing` (no sidebar, the prose as a lead and a tile per page below)</must>
</rule>

<rule id="changelog_entries" refs="system.docs_generator">
<while>a section takes the `changelog` layout</while>
<must>show each child section as an entry, its title in the margin and its notes beside it</must>
</rule>

<rule id="release_notes" refs="system.docs_generator">
<when>the tree records releases</when>
<must>render each project's release notes from its release records on the changelog page</must>
</rule>

<rule id="slots" refs="system.docs_generator">
<must>show a `slot`'s prose and nodes, each through its kind's renderer, in the page `header`, the `sidebar`, or `before` and `after` the content; with `of = <kind>`, show `before` and `after` around every node of that kind, and hand its other names to the kind's renderer to place</must>
</rule>

<example id="docs_configuration">
```heron
docs {
  theme = "npm:@acme/heron-theme@2"

  layout("api") {
    sections = [store_api]
  }

  lenses = [user, developer, explore]
}
```
</example>
