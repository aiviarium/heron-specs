# Collaboration and offline editing {#collaboration}

Multiple windows and people edit the same document simultaneously, and disconnecting or
closing a tab offline never discards work.

<rule id="realtime_sync_and_presence" refs={[system.console, documents.collaborative_pages]}>
<must>synchronise edits live with Rookery's document replica and broadcast each editor's name and caret position, displaying active collaborators as an avatar stack and named carets that clear immediately when an editor leaves</must>
</rule>

<rule id="offline_never_loses_edits" refs={[system.console, documents.collaborative_pages]}>
<while>the connection to the hub drops or the device goes offline</while>
<must>keep the open document editable, persist unconfirmed edits to local device storage so closing or reloading the window loses nothing, and reconcile and transmit all pending edits automatically with backoff once reconnected</must>
</rule>

<rule id="explicit_sync_status" refs={[system.console, quiet_ui]}>
<must>report the document's live synchronisation state (connecting, synced, saving or offline) and clearly indicate whenever unconfirmed edits are held on the local device until the replica confirms them</must>
</rule>

<rule id="readonly_and_permanent_refusal" refs={[system.console, documents.collaborative_pages]}>
<must>switch the editor to read-only when the hub permits viewing without editing, and stop reconnecting if the hub permanently refuses the document because it is deleted or forbidden</must>
</rule>
