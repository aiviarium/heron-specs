# Arranging in place {#arrange}

People tailor Crow's navigation directly on the real side bar, activity bar, home shelves
and rails. Every rearrangement obeys declared placement rules and works with mouse, touch
and keyboard alike.

<term id="arrange_mode" aliases={["arrange mode", "customise mode"]}>
An explicit editing state entered from the app menu, context menu or command palette where
the live navigation can be rearranged directly until dismissed with Done or Escape.
</term>

<term id="placement_verdict" aliases={["placement verdict"]}>
The data-driven decision saying whether an entry or widget may be placed in a target
container, accompanied by a plain-language reason whenever it is refused.
</term>

<rule id="rearrange_where_they_are" refs={[system.shell, customisation.arrange_in_place]}>
<must>let people rearrange the real navigation entries and groups directly in place (in the workbench side bar and activity bar, and on immersive home shelves, rails and drawers) rather than in a separate configuration screen</must>
</rule>

<rule id="no_toggle_checklist_dialog" refs={[system.shell, customisation.arrange_in_place]}>
<must_not>present a dialog listing every navigation entry as show or hide toggles</must_not>
<instead>provide in-place removal and a per-container Add picker showing only compatible entries</instead>
</rule>

<rule id="drag_only_in_arrange_mode" refs={[system.shell, customisation.arrange_in_place]}>
<must>allow dragging navigation entries and groups only while [arrange mode](#customisation.arrange.arrange_mode) is active, hiding drag grips and ignoring drags during normal use</must>
</rule>

<rule id="drop_areas_and_refusals" refs={[system.shell, customisation.arrange_in_place]}>
<while>dragging an entry in [arrange mode](#customisation.arrange.arrange_mode)</while>
<must>mark every potential drop container to show whether it accepts the dragged entry, and display the [placement verdict](#customisation.arrange.placement_verdict)'s plain reason at the pointer whenever a drop is refused</must>
</rule>

<rule id="keyboard_arrange_alternatives" refs={[system.shell, customisation.arrange_in_place]}>
<while>[arrange mode](#customisation.arrange.arrange_mode) is active</while>
<must>provide keyboard alternatives for every drag action: moving a focused entry across neighbours and compatible group edges with Alt and the arrow keys, plus Move and Move to actions in its menu</must>
</rule>

<rule id="per_entry_menu" refs={[system.shell, customisation.arrange_in_place]}>
<must>provide a per-entry menu in [arrange mode](#customisation.arrange.arrange_mode) to change how an entry opens (`tab`, `keep` or `split` from its allowed modes), switch a collection between `inline` and `own` (from its allowed forms), move it to another compatible group, pin or unpin it, or remove it in place</must>
</rule>

<rule id="compatible_add_picker" refs={[system.shell, customisation.arrange_in_place]}>
<must>offer on each group's Add control only compatible entries for that container that aren't already placed there, allowing removed entries to be brought back while keeping removed entries reachable through links and the command palette</must>
</rule>

<rule id="placement_constraints_as_data" refs={[system.kit, customisation.arrange_in_place]}>
<must>decide container compatibility from data (each node's `fits` tags, each container's `accepts` tags, `fixed` flags and app-owned root places), refusing cross-level moves and preventing `fixed` or root `home` and `configure` entries from being dragged away or removed</must>
</rule>

<rule id="personal_groups_and_reset" refs={[system.shell, customisation.arrange_in_place]}>
<must>let people create, rename and delete custom groups within a level (returning moved entries to their module defaults when a custom group is deleted), reset one group or reset all arrangements with confirmation, and exit [arrange mode](#customisation.arrange.arrange_mode) with Done or Escape</must>
</rule>

<rule id="touch_arrange" refs={[system.shell, phones_first]}>
<while>[arrange mode](#customisation.arrange.arrange_mode) is active on a touch screen</while>
<must>start drags from the entry's grip or tile and present per-entry menus and Add pickers as bottom sheets</must>
</rule>
