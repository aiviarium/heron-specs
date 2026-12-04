# Tabs, editor groups and history {#tabs}

In the workbench, the editor area holds tiled groups of tabs while navigation history
tracks steps down the tree rather than every transient detour.

<term id="preview_tab" aliases={["preview tab"]}>
A temporary tab opened by single-click navigation (shown in italics) that the next
navigation from the same side of the workbench replaces unless promoted.
</term>

<term id="history_stop" aliases={["history stop"]}>
One recorded [location](#navigation.nodes.location) in the navigation history stack.
</term>

<rule id="tiled_editor_groups" refs={[system.shell, navigation.one_nav_tree]}>
<must>support splitting the editor area horizontally and vertically into resizable tab groups, evening split ratios on a grip double-click and automatically removing a group when its last tab closes unless it is the only group left</must>
</rule>

<rule id="focused_group_owns_location" refs={[system.shell, navigation.one_nav_tree]}>
<must>bind the active tab of the focused editor group to the current [location](#navigation.nodes.location), drawing page actions and dialog layers only for the focused group while unfocused groups render from their own tab targets</must>
</rule>

<rule id="workspace_tab_isolation" refs={[system.shell, navigation.one_nav_tree]}>
<must>keep a separate set of editor groups and tabs per [workspace](#navigation.nodes.workspace), with root destinations sharing their own set, so one host's or project's tabs never mix with another's</must>
</rule>

<rule id="preview_tab_rules" refs={[system.shell, navigation.one_nav_tree]}>
<must>open single-clicked destinations as a [preview tab](#navigation.tabs.preview_tab) replaced only by subsequent openings from the same side (left navigation, palette or trail versus right rail), keep a docked split group separate from the opposite side, and open items clicked inside a page's list in a new tab after the list without replacing the list's tab</must>
</rule>

<rule id="promoting_and_pinning_tabs" refs={[system.shell, navigation.one_nav_tree]}>
<must>promote a [preview tab](#navigation.tabs.preview_tab) to a permanent tab on double-click, Keep open, pinning, dragging or editing inside the page, and keep pinned tabs first as compact icons immune to Close others and Close to the right</must>
</rule>

<rule id="explicit_new_tabs" refs={[system.shell, navigation.one_nav_tree]}>
<must>open a destination in a permanent tab via middle-click, Ctrl-click in the side bar, the context menu's Open in new tab or Open to the side, or the tab bar's `+` menu, and return to the prior tab when closing an empty New tab</must>
</rule>

<rule id="tab_drag_and_disambiguation" refs={[system.shell, navigation.one_nav_tree]}>
<must>allow dragging tabs to reorder along a strip, move into another group or drop on a group's edge to split a new group off, and disambiguate tabs sharing one label by displaying their parent path</must>
</rule>

<rule id="working_set_strip" refs={[system.shell, navigation.one_nav_tree]}>
<when>the current [level](#navigation.nodes.level) includes a working `set` node</when>
<must>draw its open items as a secondary tab strip below the focused editor group's tab bar with dirty marks, status indicators, close controls and drag reordering</must>
</rule>

<rule id="tree_aware_history" refs={[system.kit, navigation.one_nav_tree]}>
<must>record a new [history stop](#navigation.tabs.history_stop) when moving deeper or to a different top-level node, replace the current stop when changing a page or collection query, and prune off-trail stops when moving to a sibling or ancestor so Back follows the tree hierarchy</must>
</rule>

<rule id="history_navigation_and_persistence" refs={[system.kit, navigation.one_nav_tree]}>
<must>expose recent behind and ahead [history stops](#navigation.tabs.history_stop) in back and forward button menus and persist up to 50 stops across reloads</must>
</rule>
