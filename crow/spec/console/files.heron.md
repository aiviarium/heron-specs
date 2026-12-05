# Host files and code editing {#files}

Inside a host [workspace](#navigation.nodes.workspace), people browse files in place,
preview them beside their work, and edit code with language-server assistance.

<rule id="lazy_file_tree" refs={[system.console, navigation.one_nav_tree]}>
<must>present a host's files as a lazily loaded folder tree (folders sorted before files) with its root and "Act as" account picker (for managers) in the page head, supporting drag-and-drop upload into the chosen folder, in-pane name filtering over loaded folders, go-to-path, hidden files toggle and device-saved display details</must>
</rule>

<rule id="file_actions_and_preview" refs={[system.console, quiet_ui]}>
<must>offer Open, Preview (in a read-only panel with a button to open whole), Download, Copy path, Rename and Delete on each file row, where Rename is the host's atomic, non-overwriting rename and works for folders too, displaying images inline, offering download for other binaries and treating logs or oversized files as read-only</must>
</rule>

<rule id="code_editor_and_conflicts" refs={[system.console, console.rookery_without_private_api]}>
<must>open editable host files in a full-bleed code editor with optimistic concurrency checks on save, conflict reporting, live file watching, Revert and Copy actions, and syntax and editor colours derived solely from Crow's active theme tokens</must>
</rule>

<rule id="code_editor_key_and_menu_ownership" refs={[system.console, navigation.one_nav_tree]}>
<must>yield the shell's palette and chord shortcuts from the code editor back to the shell, suppress the editor's native context menu and open Crow's context menu populated with current editor actions</must>
</rule>

<rule id="language_servers" refs={[system.console, console.rookery_without_private_api]}>
<when>editing a file as the host's default agent account in a workspace with a matching language server</when>
<must>attach one shared language server per workspace for diagnostics, hover and completion, reconnecting and resending open documents if the stream drops, and refrain from attaching when acting as another host account</must>
</rule>
