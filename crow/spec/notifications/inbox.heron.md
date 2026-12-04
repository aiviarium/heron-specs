# Inbox, toasts and answers {#inbox}

Crow renders each person's `rookery.notify` inbox as a leading top-level view, updating
live and letting people answer prompts directly.

<rule id="inbox_view_and_folders" refs={[system.console, notifications.timely_inbox]}>
<must>expose Inbox as a top-level list view ordered newest first, paginated with Load older, with folders for All, Unread and Asks you, and a Mark all read action whenever unread items exist</must>
</rule>

<rule id="unread_badge_and_live_stream" refs={[system.console, quiet_ui]}>
<must>show the unread count as a badge on the Inbox icon only while it is above zero, and update the list and count through a reconnecting live stream that reloads the newest page upon each reconnect so notifications sent during a disconnect are never missed</must>
</rule>

<rule id="optimistic_read_state" refs={[system.console, notifications.timely_inbox]}>
<must>mark a notification read when opened or explicitly marked, updating the inbox and unread count immediately and reloading from the hub if the server refuses the update</must>
</rule>

<rule id="live_toasts" refs={[system.console, notifications.timely_inbox]}>
<when>a new notification arrives while Crow is in the foreground (or system notifications aren't enabled for its kind)</when>
<must>display a toast offering the notification's single answer action directly when it has one, an Answer button opening the notification when it has multiple actions, or an Open button when it links to a navigable resource</must>
</rule>

<rule id="interactive_answers" refs={[system.console, notifications.timely_inbox]}>
<must>present an unanswered notification's action choices as buttons on its page and in its menu, record the chosen answer once, display the recorded answer thereafter and mark the notification read</must>
</rule>

<rule id="entity_links" refs={[system.console, navigation.one_nav_tree]}>
<when>a notification includes a resource URI such as `host://`, `machine://`, `space://`, `job://`, `service://`, `plugin://` or `document://`</when>
<must>offer to open the corresponding Crow destination whenever a page is registered for that entity kind, marking the notification read as it opens</must>
</rule>
