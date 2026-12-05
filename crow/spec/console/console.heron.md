# The Rookery console {#console}

[Rookery](#rookery) doesn't publish a user interface of its own. Crow's console
integration mounts automatically for every `rookery.console` facet the hub offers and
registers its places, collections, workspaces and widgets through Crow's navigation and
widget models.

<rule id="mount_per_console_facet" refs={[system.console, console.rookery_without_private_api]}>
<must>mount a console instance for every `rookery.console` facet advertised by the hub, scoping all node, ref and part identifiers under that facet's namespace and showing each place only while the hub offers its underlying Rookery facet</must>
</rule>

<rule id="places_grouped_by_domain" refs={[system.console, navigation.one_nav_tree]}>
<must>organise Rookery's places by what they are rather than under a vendor heading, putting Inbox, Projects and Documents at the root; Machines, Hosts, Services, Provisioners and Network under Mesh; People, Groups, Grants and You under Team; Jobs and Audit under Activity; and Rookery's overview, settings categories, Notifications, Plugins and Plugin sources under Settings in the Hub group</must>
</rule>

<rule id="hosts_and_projects_as_workspaces" refs={[system.console, navigation.one_nav_tree]}>
<must>declare hosts and projects as [workspaces](#navigation.nodes.workspace) with semantic [purposes](#navigation.nodes.purpose): giving each host its overview (`home`), sessions, files, services and volumes (`browse`), units, logs and actions (`operate`), full-bleed split remote desktop (`fill` and `split`) and profile (`configure`), and giving each project its widget overview (`home`) and project tools (`browse`)</must>
</rule>

<rule id="console_widgets" refs={[system.console, widgets.one_widget_model]}>
<must>contribute Home dashboard widgets for hosts, machines and jobs and project overview widgets for members and sub-projects, each opening the listed item on selection and polling live while shown</must>
</rule>

<rule id="local_hub_capabilities_only" refs={[system.console, console.rookery_without_private_api]}>
<must>provide the hub's display name, the signed-in person's name and avatar (matching the hub's authenticated principal) and hub preference storage (`client.crow.*`) solely from the hub's own Rookery instance, never from a peered hub</must>
</rule>

<rule id="schema_driven_plugin_ui" refs={[system.console, console.rookery_without_private_api]}>
<must>draw forms for host features, provisioners, service specs and plugin actions directly from their Sparrow schema definitions and `ui.*` annotations without hard-coding plugin-specific fields</must>
</rule>

<rule id="terminal_program_status" refs={[system.console, quiet_ui]}>
<must>show a terminal's [program status](#rookery.terminals.status.program_status) in the host's session list and in the terminal's page head, in the words `running`, `working`, `needs permission`, `has a question`, `needs sign-in`, `blocked`, `idle`, `done` and `error`, with the word first and the app after it (`needs permission · demo`) when the program reports one, so a line cut short loses the app, never the word; show the program's message in the page head; and show a blocked or failed session's word on its tile in the phone's session list, in the tone of its status</must>
</rule>
