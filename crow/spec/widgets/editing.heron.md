# Editing and sharing widget layouts {#editing}

People assemble, move, resize, configure and remove widgets directly on the live area in
an explicit edit mode, keeping personal layouts with optional sharing per project space.

<rule id="edit_widgets_in_place" refs={[system.kit, widgets.one_widget_model]}>
<must>keep widgets interactive and non-draggable during normal use, and enable moving, resizing, adding, configuring and removing only while edit mode is active, showing one in-flow edit bar at the top of the area (with Reset, Share where supported and Done) that covers no widget</must>
</rule>

<rule id="zone_add_compatible_only" refs={[system.kit, widgets.one_widget_model]}>
<must>list in each zone's Add picker only widgets that pass the [placement verdict](#customisation.arrange.placement_verdict) for that area and zone and aren't already placed (unless the widget allows multiple instances)</must>
</rule>

<rule id="move_and_resize_in_place" refs={[system.kit, widgets.one_widget_model]}>
<while>a [widget area](#widgets.model.widget_area) is being edited</while>
<must>let people drag widgets within or between zones (fading incompatible zones and showing the refusal reason), resize grid widgets in cells within their declared min/max bounds (and column cards across their declared heights), and perform the same moves and resizes by keyboard (arrow keys to move, Shift+arrow keys to resize) or from each widget's menu</must>
</rule>

<rule id="controls_never_cover_widget" refs={[system.kit, quiet_ui]}>
<must>place a widget's edit grip, resize handle and action menu beside or beneath the widget rather than over its content, and open the same widget menu on right-click or touch long press</must>
</rule>

<rule id="configure_and_remove_in_place" refs={[system.kit, widgets.one_widget_model]}>
<while>a [widget area](#widgets.model.widget_area) is being edited</while>
<must>open a widget's schema-driven configuration form in place (as a popover on desktop or bottom sheet on a phone) when pressed or chosen from its menu, persist its settings as JSON on the placement, and allow removing the widget in place</must>
</rule>

<rule id="phone_grid_stacking" refs={[system.kit, phones_first]}>
<when>a grid zone is viewed on a [phone](#principles.phone_viewport) or narrow width</when>
<must>stack its widgets into one column with non-drag Move earlier and Move later controls (at least 44 px tall) without losing the saved 12-column desktop coordinates</must>
</rule>

<rule id="widget_persistence_and_sharing" refs={[system.kit, customisation.arrange_in_place]}>
<must>persist each area's layout per person on the hub under `client.crow.*` with local device fallback, following live module defaults until the person edits; inside a project space, show the space's shared layout until the person saves their own, with actions in edit mode to share a layout with the space or revert to the space's shared layout</must>
</rule>
