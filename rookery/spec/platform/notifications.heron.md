# Notifications {#notifications}

Each person has an inbox on `rookery.notify` where Rookery's services, nodes and plugins deliver
notices and prompts.

<term id="notification">
A message in a person's inbox carrying a [kind](#platform.notifications.notification_kind), title,
optional body, optional entity link, optional sender data, optional offered answers, read timestamp
and chosen answer.
</term>

<term id="notification_kind" aliases={["notification kind"]}>
A dotted identifier naming a category of notification, such as `rookery.mention` or
`rookery.issues.assigned`, that people may mute or route individually.
</term>

<rule id="who_sends" refs="system.server">
<must>allow only nodes, plugins and administrators to send notifications to people, and restrict each plugin to [notification kinds](#platform.notifications.notification_kind) under its own plugin id</must>
</rule>

<rule id="muted_kinds" refs="system.server">
<must>put a [notification](#platform.notifications.notification) in a person's inbox unless they have muted its kind, and keep each person's per-kind mute and system-notification preferences</must>
</rule>

<rule id="read_state" refs="system.server">
<must>list a person's notifications newest first with the total unread count, allow filtering to unread notifications alone, and let a person mark specific notifications or all notifications read</must>
</rule>

<rule id="answer_once" refs="system.server">
<must>accept one offered answer per [notification](#platform.notifications.notification), mark the notification read when answered, refuse any unoffered or second answer, and deliver an event carrying the answer to the notification's sender</must>
</rule>

<rule id="live_inbox" refs="system.server">
<must>stream new notifications to a person's watch as they arrive until the caller ends the call</must>
</rule>
