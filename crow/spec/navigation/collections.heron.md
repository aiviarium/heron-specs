# Collections and items {#collections}

Collections represent lists of domain things: hosts, machines, projects, pages,
notifications, issues and agent sessions. Each module supplies items, columns, filters
and actions, and the shell draws them everywhere.

<term id="collection_query" aliases={["query"]}>
The active filter state of a collection: search text, selected folder, facet values,
revealed toggles, sort order and field grouping.
</term>

<rule id="inline_and_own_forms" refs={[system.shell, navigation.one_nav_tree]}>
<must>render a collection either `inline` directly inside the navigation (up to its item limit with a "Show more" control that always keeps the active item visible) or `own` as one entry that opens a full collection page</must>
</rule>

<rule id="item_properties" refs={[system.kit, quiet_ui]}>
<must>draw each collection item with its mark (icon or avatar), label, optional metadata, live status or unread mark, placing pinned items first, hiding archived items unless a toggle reveals them, and supporting nested tree items whose ancestors remain shown during search</must>
</rule>

<rule id="query_controls_by_shell" refs={[system.shell, shells_decide]}>
<must>draw a collection's search field, mutually exclusive folders with counts, field facets, reveal toggles, sorting and field grouping from its declaration, filtering locally unless the collection marks its query `remote`</must>
</rule>

<rule id="query_in_location" refs={[system.kit, navigation.one_nav_tree]}>
<must>keep the active [query](#navigation.collections.collection_query) on the [location](#navigation.nodes.location) segment and remember it per collection and target across reloads, replacing rather than appending a history stop when the query changes</must>
</rule>

<rule id="four_action_levels" refs={[system.shell, navigation.one_nav_tree]}>
<must>expose collection actions at four levels: collection-wide actions (with create as primary), bulk actions while items are selected, group actions on each computed group heading, and per-item menus</must>
</rule>

<rule id="standard_item_ops" refs={[system.kit, quiet_ui]}>
<must>add standard item operations declared by a collection (in-place rename, pin, archive, remove with Undo when restorable or confirm otherwise, and manual reorder when unsorted) consistently to each item's menu</must>
</rule>

<rule id="beside_tools" refs={[system.shell, navigation.one_nav_tree]}>
<when>a collection declares a panel to open its items beside the current view</when>
<must>treat it as a tool of its scope on the right rail rather than a left-side navigation row, opening each selected item in that panel with a way back to the list</must>
</rule>

<rule id="shell_picks_collection_layout" refs={[system.shell, shells_decide]}>
<must>choose how to draw a collection's body from the layout and available width (a table in the workbench stage, tiles in the immersive stage, and a list in side bars or phones) unless the collection explicitly specifies a specialised layout such as a board</must>
</rule>
