# Enrolment {#enrolment}

Every route ends in the same step on the machine: `host join` installs the mesh with a
certificate and the host daemon with its credential and the hub's URL and pin, and the
server registers the host's node in the hub.

| Route                       | First contact                                                                                     |
| --------------------------- | ------------------------------------------------------------------------------------------------- |
| A machine on a nest         | The nest's daemon pushes its own program and an invite through the engine's API, without SSH      |
| An existing server          | SSH from the server or the command line, with a key or a password used once                       |
| A laptop behind NAT         | The install script with an invite; needs only outbound UDP to the lighthouse                      |
| A cloud machine             | A cloud-init seed holding an invite                                                               |
| Bare metal                  | The installer media ([installer media](#setup.media))                                             |

<rule id="invite_once" refs="system.server">
<must>make host invites that work once, for an hour over SSH and for a day in a seed or on media</must>
</rule>

<rule id="ssh_secret_handling" refs="system.server">
<must>hold a password typed for SSH enrolment in memory only until the job that uses it takes it, never in the job's parameters, its log or a command line</must>
</rule>

<rule id="host_key_confirmed" refs="system.server">
<must>show an SSH host's key and have it confirmed before the first connection, record it, and refuse a changed key</must>
</rule>

<rule id="failed_join_removed" refs="system.server">
<if>a host added over SSH doesn't join</if>
<must>remove it again</must>
</rule>

<rule id="non_root_agent" refs="system.command_line">
<while>enrolling over SSH as a user other than root</while>
<must>run the join with non-interactive sudo and make that user the [agent account](#hosts.hosts.agent_account)</must>
</rule>

<rule id="join_refuses_control_host" refs="system.command_line">
<must>refuse to join the control host, which already runs the mesh; the install makes it a nest of its own when asked</must>
</rule>
