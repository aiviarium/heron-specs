# Muting and system notifications {#preferences}

People choose which notification kinds to mute and which appear as operating-system
notifications when Crow is in the background.

<rule id="per_kind_settings_list" refs={[system.console, notifications.timely_inbox]}>
<must>list every notification kind the person has received or configured under Settings in Hub as Notifications, showing a readable name alongside its kind identifier</must>
</rule>

<rule id="per_kind_mute" refs={[system.console, notifications.timely_inbox]}>
<must>provide a mute toggle per kind in Settings and a Mute action in every notification's menu (with an Undo toast), persisting each preference on Rookery and reverting locally if saving fails</must>
</rule>

<rule id="system_notifications" refs={[system.console, notifications.timely_inbox]}>
<must>offer a per-kind system notification toggle that requests platform permission when enabled, disables itself while the kind is muted or platform permission is denied, and delivers a native system notification (focusing Crow and opening the target when clicked) instead of an in-app toast whenever Crow isn't in the foreground</must>
</rule>
