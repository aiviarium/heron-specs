# The console {#console}

Rookery publishes no web module. Crow's Rookery integration draws the console for every
`rookery.console` facet it finds, in any shell.

<rule id="admin_parity" refs="system.server">
<must>offer through its facets everything the console administers: people, groups, grants, plugins and sources with their keys, profiles, hosts, machines, provisioners, jobs, audit, mesh invites and revocation</must>
</rule>

<rule id="cli_only" refs="system.command_line">
<must>keep to the command line what needs root on the machine it runs on or a key that stays with a person: the server's status and doctor, installs, joining the mesh or a host, the host daemon, installer media, signing plugins, and signing in and out</must>
</rule>

<rule id="forms_from_types" refs="system.server">
<must>annotate every struct a client fills in with labels, help, defaults, secrets, choices and groups, so a client draws its form from the schema alone</must>
</rule>
