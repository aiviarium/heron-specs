# Shells, bars and panels {#shells}

Crow provides one shell frame with two built-in layouts: the workbench on desktop screens
and the immersive layout on phones or full-screen mounts. Both draw the same navigation
tree and share one top app bar.

<rule id="workbench_frame" refs={[system.shell, shells_decide]}>
<must>arrange the desktop workbench with a top app bar (app menu behind the mark, history arrows, workspace trail with sibling switchers, centred palette trigger and trailing status items, with no separate status bar), a left activity bar, a resizable left side bar, an editor area, an optional bottom panel and a right rail with a right side bar</must>
</rule>

<rule id="activity_bar_outside_workspace" refs={[system.shell, navigation.one_nav_tree]}>
<while>outside any [workspace](#navigation.nodes.workspace)</while>
<must>place Home first on the activity bar, followed by one view per top-level collection without a group and one per root section or group, with Settings at the foot, toggling the left side bar closed when clicking the active view again</must>
</rule>

<rule id="activity_bar_inside_workspace" refs={[system.shell, navigation.one_nav_tree]}>
<while>inside a [workspace](#navigation.nodes.workspace)</while>
<must>replace the activity bar's middle views with the workspace's `browse` entries (changing only the left side bar without replacing editor tabs), keep Settings at the foot and a leading slash in the app bar trail to return Home, and show the workspace's `home`, tools and `operate` items on the right rail's top with `fill` and `configure` pages at its foot</must>
</rule>

<rule id="sidebar_never_drills" refs={[system.shell, navigation.one_nav_tree]}>
<must>keep the workbench left side bar as a flat or foldable tree of its view rather than drilling into nested levels, folding subjects and navigable collections out under their rows and showing a multi-page item's pages as a tab strip over its editor</must>
</rule>

<rule id="pane_head_and_search" refs={[system.shell, quiet_ui]}>
<must>draw each workbench pane head on one line with its title, primary action icons, a search toggle that expands a filter row below the head (clearing and collapsing on Escape) and a view-options menu</must>
</rule>

<rule id="settings_window_overlay" refs={[system.shell, navigation.one_nav_tree]}>
<when>a person opens a root `configure` destination such as Settings in the workbench</when>
<must>present it in a modal window over the current [workspace](#navigation.nodes.workspace) without disturbing the underlying location, rails or tabs, closing the window when moving outside it</must>
</rule>

<rule id="hub_connection_quiet" refs={[system.shell, quiet_ui]}>
<must>show the hub connection status in the app bar only while the connection isn't healthy, and keep hub switching, adding, renaming and forgetting solely in Settings under Hubs</must>
</rule>

<rule id="immersive_layout" refs={[system.shell, phones_first]}>
<when>running on a [phone](#principles.phone_viewport) or in an immersive mount</when>
<must>draw one top bar (menu or back, trail on desktop, current title, page actions), Home as shelves of tiles per section and inline collection, multi-page levels as a rail of icon tiles in folding section boxes (folding the least recently used section first when space runs short), and a bottom-free screen with search in the top bar</must>
</rule>

<rule id="immersive_fill_and_gestures" refs={[system.shell, phones_first]}>
<must>give a `fill` page the full stage height without a side rail in immersive layout so bottom controls fit on screen, support left-edge swipe back on touch screens, and present drill panels as expandable bottom sheets on phones or end-edge sheets on desktop</must>
</rule>

<rule id="drill_panels" refs={[system.shell, navigation.one_nav_tree]}>
<must>allow a panel to drill into linked things with its own back trail without recording browser or navigation history stops, offer only panels not covered by the current page, and close panels on Escape or their close button</must>
</rule>

<rule id="frameless_title_bar" refs={[system.shell, shells_decide]}>
<while>hosted in a desktop window without a native frame</while>
<must>let the app bar drag the window as its title bar while leaving room for operating-system window controls</must>
</rule>
