# Principles, parts and presentation {#principles}

Crow is the app and app framework on [Sparrow](#sparrow). Modules declare what exists as
semantic data and overridable [parts](#principles.part). Shells decide how to draw and
arrange them on desktops and phones.

<term id="part">
A named, versioned UI building block (`<namespace>.<local>@<major>`) with a default
presentation that a module or shell can wrap or replace live.
</term>

<term id="phone_viewport" aliases={["phone viewport", "phone"]}>
A narrow window (up to 720 px wide) or a short touch landscape screen (under 500 px tall),
where Crow switches to its touch-first presentation without losing location or open work.
</term>

<rule id="modules_declare_data" refs={[system.module, shells_decide]}>
<must>declare navigation destinations, lists, actions, panels and widgets as data, and draw only page, panel or dialog content</must>
<then>every shell, shortcut, history stop and command palette sees the same structure</then>
</rule>

<rule id="modules_no_nav_chrome" refs={[system.module, shells_decide]}>
<must_not>draw its own sidebar, back button, breadcrumb trail, page tabs, or list search and filter chrome for navigation</must_not>
<instead>contribute navigation nodes and collections for the shell to draw</instead>
</rule>

<rule id="part_layers" refs={[system.kit, shells_decide]}>
<must>resolve each [part](#principles.part) through three ranks (default, module override and shell override) where the highest rank and newest layer within a rank win, and pass the next layer down so an override can wrap, delegate or replace</must>
</rule>

<rule id="part_namespaces" refs={[system.kit, shells_decide]}>
<must>restrict a module to adding defaults and module overrides within its own facet namespace (unless the shell grants more prefixes), while allowing the shell to override any part</must>
<then>removing a module withdraws every part layer, node and contribution it registered</then>
</rule>

<rule id="part_versioning" refs={[system.kit, shells_decide]}>
<must>keep a [part](#principles.part)'s contract stable within a major version, and introduce a new major suffix (`@2`) for breaking changes</must>
</rule>

<rule id="quiet_ui_meaning" refs={[system.kit, quiet_ui]}>
<must>convey meaning through labels, titles, values and errors rather than explanatory prose, showing indicators only for unusual states or counts above zero, and hiding settings or actions the person may not use instead of disabling them</must>
</rule>

<rule id="quiet_ui_visuals" refs={[system.kit, quiet_ui]}>
<must>mark selection with a surface fill rather than outlines or weight changes that reflow text, reserve the accent colour for primary actions, focus rings, checked controls and live indicators, and avoid animating content swaps</must>
</rule>

<rule id="themes_and_tokens" refs={[system.kit, quiet_ui]}>
<must>support light and dark themes (dark by default, or following the system) with an adjustable accent colour, radius, density and backdrop layers, driven through semantic design tokens so themes and shells restyle defaults without replacing parts</must>
</rule>

<rule id="phones_first_class" refs={[system.shell, phones_first]}>
<when>the viewport is a [phone](#principles.phone_viewport)</when>
<must>size touch targets to at least 44 px, present overlays, menus and pickers as bottom sheets, size text fields so the browser doesn't zoom, and never hide a required control behind hover alone</must>
</rule>

<rule id="viewport_continuity" refs={[system.shell, phones_first]}>
<when>a window crosses between desktop and [phone](#principles.phone_viewport) sizes</when>
<must>redraw the layout while preserving the current location, open work and hub connection</must>
</rule>

<rule id="single_action_declaration" refs={[system.kit, quiet_ui]}>
<must>use each item's declared action list for both its visible menu button and its context menu (opened by right-click, long press on touch, Shift+F10 or the menu key), placing destructive actions last behind a separator</must>
</rule>

<rule id="browser_context_menu_suppressed" refs={[system.shell, quiet_ui]}>
<must>suppress the browser's default context menu across the shell, offering a text edit menu (Cut, Copy, Paste, Select all) in text fields and on selected text on desktop while leaving long-press text selection to the operating system on touch screens</must>
</rule>

<rule id="lists_and_tables_unified" refs={[system.kit, phones_first]}>
<must>render tables and lists through one model with keyboard navigation, typeahead, selection, virtualisation past 100 rows, column sorting and resizing, and automatic fallback to a list layout on phones or in narrow panes</must>
</rule>

<rule id="schema_forms" refs={[system.kit, shells_decide]}>
<must>derive typed form fields, groups, defaults, validation and labels directly from Sparrow schema types and `ui.*` annotations</must>
</rule>

<rule id="toasts_and_confirmations" refs={[system.kit, quiet_ui]}>
<must>pause toast timers on hover or focus, keep action toasts visible long enough to reach Undo, announce danger toasts at once, and require explicit choice on confirmation and prompt dialogs without closing on outside clicks</must>
</rule>
