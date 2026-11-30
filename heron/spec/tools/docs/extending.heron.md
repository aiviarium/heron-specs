# Extending {#extending}

The generator is a set of parts a package can restyle, replace or add to, configured
once per tree by `std/site`.

<term id="site_block">
A tree's `site { … }` block from `std/site`: its [theme package](#tools.docs.extending.theme_package), its
`subject`, its `urls`, its [site URL](#tools.docs.publishing.site_url) and [social image](#tools.docs.publishing.social_image), its `depth`, the `lenses` its site builds, its [mounted sites](#tools.docs.sites.mounted_site), whether it writes the `reference`, the imported packages its [schema reference](#tools.docs.reference.schema_reference) lists, its [declared areas](#tools.docs.site.declared_area), a `layout` per group of sections and its `slot`
nodes.
</term>

<term id="theme_package">
A package of design tokens, fonts, logos, stylesheets and scripts, `npm:<name>@<major>` found in a
`node_modules` folder at or above the file naming it, or a folder. Its
`heron-theme.json` lists a token file in the format of the design system's `tokens.json`, its font faces, its
logo, the logo's version for the light theme, its page icon and that icon's version for light backgrounds, whether the logo includes the site's name, as a lockup does, its lockup, the large logo a home
page's heading shows, and that lockup's version for the light theme, its stylesheets, and its scripts, JavaScript or
TypeScript modules.
</term>

<rule id="theme_layer" refs="system.docs_generator">
<must>compose a [theme package](#tools.docs.extending.theme_package) into `_assets/theme/theme.css` in `@layer theme`, after the built-in theme in `@layer heron`, copy its fonts, logos and icons beside it, show its logo in the top bar, its light version in the light theme where it has one, with the site's title beside it, or for screen readers alone where the logo includes the name, and link its icon as every page's icon, its light version where the reader's system prefers light</must>
<then>a theme changes the look without touching structure</then>
</rule>

<rule id="theme_bundles" refs="system.docs_generator">
<must>bundle a [theme package](#tools.docs.extending.theme_package)'s stylesheets, in order, with the stylesheets they import and the files they reference, into its `theme.css`, and its scripts, in order, with the modules they import and TypeScript compiled, into `_assets/theme/theme.js`, loaded as a module by every page, each file referenced copied beside them</must>
<then>a site is customized with a theme's own CSS and code, built by `heron generate docs` alone</then>
</rule>

<rule id="theme_bundle_errors" refs="system.docs_generator">
<if>a [theme package](#tools.docs.extending.theme_package)'s stylesheet or script doesn't parse, or imports a file that isn't there</if>
<must>fail with the file, the line and the error</must>
</rule>

<rule id="home_lockup" refs="system.docs_generator">
<while>the [theme package](#tools.docs.extending.theme_package) has a lockup</while>
<must>show the lockup as the heading of the home page, labelled with the heading's text, its light version in the light theme where it has one</must>
</rule>

<rule id="layouts_per_section" refs="system.docs_generator">
<must>give the sections a `layout` names, and the pages below them, that layout: `docs` (the default), `api` (the page joins the API reference), `changelog` (each child section is an entry on one page, in the order written) or `landing` (no sidebar, the prose as a lead and a tile per page below)</must>
</rule>

<rule id="changelog_entries" refs="system.docs_generator">
<while>a section takes the `changelog` layout</while>
<must>show each child section as an entry, its title in the margin and its notes beside it</must>
</rule>

<rule id="slots" refs="system.docs_generator">
<must>show a `slot`'s prose and nodes, each through its kind's renderer, in the page `header`, the `sidebar`, or `before` and `after` the content; with `of = <kind>`, show `before` and `after` around every node of that kind, and hand its other names to the kind's renderer to place</must>
</rule>

<example id="docs_configuration">
```heron
site {
  theme = "npm:@acme/heron-theme@2"

  layout("api") {
    sections = [store_api]
  }

  lenses = [user, contributor, explore]
}
```
</example>
