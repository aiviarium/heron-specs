# Settings {#settings}

Crow combines device-local app settings and Rookery's layered hub settings inside one
Settings subject without creating separate settings screens per host or project.

<rule id="app_vs_hub_settings" refs={[system.shell, console.rookery_without_private_api]}>
<must>group device-only app settings (Appearance, Hubs and Sign-in) under This app (keeping their values on the local device and never sending them to the hub) and place Rookery's settings categories, Notifications, Plugins, Plugin sources and About under Hub</must>
</rule>

<rule id="dynamic_settings_categories" refs={[system.console, console.rookery_without_private_api]}>
<must>register one Settings page per Rookery settings category with every setting's title and key indexed as searchable keywords, refreshing categories when opened so newly installed plugins' settings appear without a reload</must>
</rule>

<rule id="scope_follows_workspace" refs={[system.console, navigation.one_nav_tree]}>
<when>a person opens Settings from inside a host or project [workspace](#navigation.nodes.workspace)</when>
<must>pre-select that workspace's scope in the settings page head's level picker, list only settings writable or applicable at the chosen level, and keep the selected level as the person moves between settings pages</must>
</rule>

<rule id="setting_row_controls" refs={[system.console, quiet_ui]}>
<must>show each setting's resolved source layer and modified marker, save switches and choices immediately while offering Save and Discard for edited text, support filtering to "Only changed here", and provide Reset, Lock (where permitted) and Copy in each setting's menu</must>
</rule>
