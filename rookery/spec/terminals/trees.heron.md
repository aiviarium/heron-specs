# Terminal accessibility trees {#trees}

<term id="tree">
A terminal's screen read as a labelled tree of nodes, regions, boxes, input lines, menus
and lists with their selection, status lines and prompts, each with its text and its place on
the screen.
</term>

<term id="profile">
A declarative description of how one TUI's screen is segmented and labelled. Rookery comes
with profiles for common agent CLIs, and plugins can declare more.
</term>

<rule id="stable_ids" refs="system.host_daemon">
<must>give a node of a [tree](#terminals.trees.tree) the same id in every frame while it stays the same thing on the screen</must>
<then>a caller can follow a menu or an input line as the TUI redraws</then>
</rule>

<rule id="profiles_chosen" refs="system.host_daemon">
<must>read a terminal's tree with the [profile](#terminals.trees.profile) that matches the program running in it, or one the caller names, and fall back to a generic segmentation without one</must>
</rule>

<rule id="tree_read" refs="system.host_daemon">
<must>answer a session's current tree, and the nodes or text a locator finds in it</must>
</rule>

<rule id="tree_wait" refs="system.host_daemon">
<must>wait, until a deadline the caller gives, for a condition on a session's screen, text or a node appearing or leaving or the screen settling, and answer the tree when it holds or a timeout when the deadline passes</must>
</rule>

<rule id="tree_actions" refs="system.host_daemon">
<must>act on a session in the tree's terms, typing into an input, pressing keys and choosing an item of a menu, with the grant to write to the session</must>
</rule>

<rule id="profiles_measured" refs="system.server">
<must>hold each profile it ships to a score against labelled recordings of its TUI</must>
</rule>
