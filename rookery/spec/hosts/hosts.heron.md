# Hosts and their daemon {#hosts}

<term id="host_type" aliases={["host type"]}>
What a host is for: `managed`, a server Rookery applies; `nest`, a host where machines are
made; or `workstation`, a machine people and agents work on, with a desktop.
</term>

<term id="agent_account" aliases={["agent account"]}>
The host's account that agents and members work as: `agent` unless the host was joined with
another, or a workstation's apply names one.
</term>

<rule id="typed_operations" refs="system.host_daemon">
<must>offer a host's built-in operations as typed methods of `rookery.host@1`: status, power, package upgrades, sessions, files, units, logs, processes, network and apply</must>
</rule>

<rule id="power_refused" refs="system.host_daemon">
<while>sessions run on the host</while>
<must>refuse to reboot, power off or suspend it unless the call forces it</must>
</rule>

<rule id="files_as_agent" refs="system.host_daemon">
<must>act on files as the [agent account](#hosts.hosts.agent_account), with its home as the root, and act as root or another account of the host only in the methods that require `manage`</must>
</rule>

<rule id="host_files" refs="system.host_daemon">
<must>keep on the host only its identity, name, hub URL and pin, its link credential, its mesh files and its own record of the last apply, and take nothing else as configuration</must>
</rule>

<rule id="record_rebuilds" refs="system.host_daemon">
<when>it starts</when>
<must>publish the facets of its last successful apply again from its own record, without the server</must>
</rule>

<rule id="host_names" refs="system.server">
<must>let a host's name change while its [id](#topology.host_id) never does, and show a machine under its host's current name</must>
</rule>

<rule id="remove_host" refs="system.server">
<must>remove a host as a job, destroying its machine too only when asked, and leaving the machine without a host otherwise</must>
</rule>

<rule id="older_hosts_link" refs="system.server">
<must>keep publishing the earlier, compatible documents of the interfaces hosts implement, so a host whose daemon predates an additive change still links, and fail only the methods it lacks</must>
</rule>

<rule id="quarantined_facets_daemon" refs="system.host_daemon">
<when>the hub quarantines one or more of the host's facets</when>
<must>keep the host's link active, continue serving its remaining facets and log and report the quarantined facets with their reasons</must>
</rule>

<rule id="quarantined_facets" refs="system.server">
<when>the hub's watch reports quarantined facets for a host</when>
<must>keep the host's state online and carry each quarantined facet with its reason in `rookery.hosts` (`Hosts.list`, `Hosts.get`, `Hosts.getByName`, `Hosts.watch`)</must>
</rule>
