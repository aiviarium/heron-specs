# Keyboard ownership and command palette {#keys}

Keyboard shortcuts follow strict ownership boundaries so editors, text inputs and menus
never fight shell chrome, and one command palette opens every destination, item, page
action and command.

<term id="esc_stack" aliases={["Esc stack"]}>
The ordered stack of dismissible shell layers (menus, dialogs, panels, side segments and
edit modes) where pressing Escape closes only the newest layer.
</term>

<rule id="fields_take_keys_first" refs={[system.shell, navigation.one_nav_tree]}>
<while>focus is inside a text field, select control or rich editable surface</while>
<must>leave typing, editing and navigation shortcuts (including Ctrl/Cmd+K, Ctrl/Cmd+B, Ctrl/Cmd+1 through 9, Ctrl/Cmd+[ and ], and Alt+arrows) to the field, keeping only Ctrl/Cmd+Shift+P active to open the command palette</must>
</rule>

<rule id="claimed_events_ignored" refs={[system.shell, navigation.one_nav_tree]}>
<must>listen for shell shortcuts after content handlers in the bubble phase and ignore any key event that content already handled, that belongs to an input composition, or that arrives while a menu, sheet, dialog or flow is open</must>
</rule>

<rule id="escape_closes_top_layer_only" refs={[system.shell, navigation.one_nav_tree]}>
<when>the person presses Escape</when>
<must>close only the newest active layer on the [Esc stack](#navigation.keys.esc_stack) and stop the key there so closing a menu or panel never also moves back</must>
</rule>

<rule id="standard_shell_shortcuts" refs={[system.shell, navigation.one_nav_tree]}>
<must>bind Ctrl/Cmd+[ and ] (plus Alt+Left/Right and mouse back/forward buttons) to history, Ctrl/Cmd+1 through 9 to the current [level](#navigation.nodes.level)'s pages, Ctrl/Cmd+B and Ctrl/Cmd+Alt+B to toggle the left and right side bars, Ctrl/Cmd+Shift+P and Ctrl/Cmd+K to the palette, and workbench tab and group shortcuts (split, new tab, close tab, switch tab and focus group)</must>
</rule>

<rule id="pane_scoped_find" refs={[system.shell, navigation.one_nav_tree]}>
<when>the person presses Ctrl/Cmd+F in the workbench</when>
<must>open or focus the search field of the focused pane, falling back to the pane under the pointer or the last interacted pane, and leaving the key alone if no searchable pane applies</must>
</rule>

<rule id="palette_go_and_search" refs={[system.shell, navigation.one_nav_tree]}>
<must>list all reachable navigation destinations (matched by label and keywords) in the command palette's default mode, and once text is typed also search navigable items across root collections and collections on the active stack</must>
</rule>

<rule id="palette_commands_and_switcher" refs={[system.shell, navigation.one_nav_tree]}>
<must>switch the command palette to actions with `>` (module commands, current page actions, available panels and shell actions) and to a quick switcher of the current [level](#navigation.nodes.level)'s pages with `:` showing their number shortcuts</must>
</rule>

<rule id="palette_on_phone" refs={[system.shell, phones_first]}>
<when>opened on a [phone](#principles.phone_viewport)</when>
<must>present the command palette full screen with a visible Cancel control</must>
</rule>
