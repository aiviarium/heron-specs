# Terminal accessibility trees {#trees}

<term id="tree">
A terminal's screen read as a labelled tree of nodes, panes, dialogs, inputs, menus and lists with
their selection, tables, hints, progress lines and status lines, each with its text, states, tags
and screen bounds.
</term>

<term id="profile">
A declarative description of how one TUI's screen is tagged, its named states (including optional
mapping to coding-agent states and an unrecognised threshold), version-specific variants and named
actions. Rookery ships built-in profiles, and plugin features may install more.
</term>

<rule id="stable_ids" refs="system.host_daemon">
<must>give a node of a [tree](#terminals.trees.tree) the same id in every frame while it stays the same thing on the screen, reading frames once output settles and avoiding mid-frame synchronized updates</must>
<then>a caller can follow a menu or an input line as the TUI redraws</then>
</rule>

<rule id="profiles_chosen" refs="system.host_daemon">
<must>read a terminal's tree with the [profile](#terminals.trees.profile) that matches the program in its foreground (and its version read from the screen) or one the caller names, fall back to generic segmentation without one, let a feature's profile replace a built-in profile of the same id, and report unreadable profiles with their errors when listing profiles</must>
</rule>

<rule id="tree_read" refs="system.host_daemon">
<must>answer a terminal's current tree with its profile state, unrecognised flag and output offset, and locate nodes by tag, role, id or text as well as screen text by exact piece, substring or regular expression</must>
</rule>

<rule id="tree_wait" refs="system.host_daemon">
<must>wait, up to a bounded deadline, for a profile state, text appearing or leaving, a tagged node, a settled screen or a compound condition in the profile's terms to hold (optionally without a break for a given hold duration), and answer whether the condition was met, why it failed on timeout, the current profile states and the output offset</must>
</rule>

<rule id="tree_actions" refs="system.host_daemon">
<must>run a [profile](#terminals.trees.profile) action by checking its precondition, executing its steps (keys, typing, pasting, menu selection and waits) with caller variables and verifying its postcondition, failing with the current tree when any check fails, and select menu items step by step by position, label, key or shortcut with optional confirmation under the same access as the session</must>
</rule>

<rule id="profiles_measured" refs="system.server">
<must>hold each profile it ships to a score against labelled recordings of its TUI</must>
</rule>
