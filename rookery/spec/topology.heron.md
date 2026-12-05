# Nodes, facets and calls {#topology}

Rookery speaks only Sparrow. Every capability is a facet on one of two kinds of node, and a
facet's name says where it comes from: the machine's node first, then what is inside it.

| Node                     | Its facets                                                                                     |
| ------------------------ | ---------------------------------------------------------------------------------------------- |
| `rookery`                | The domain: `rookery.hosts`, `.profiles`, `.provisioners`, `.machines`, `.mesh`, `.plugins`, `.access`, `.release`, `.console` |
| `rookery`                | The platform: `rookery.data`, `.spaces`, `.entities`, `.documents`, `.issues`, `.messages`, `.connections`, `.storage`, `.settings`, `.secrets`, `.blobs`, `.jobs`, `.topics`, `.events`, `.notify`, `.schedules`, `.audit`, `.users` |
| `rookery`                | Plugins' facets, `rookery.p.<plugin>` and below                                                |
| `host.<id>`              | The host itself, `host.<id>`; one `host.<id>.f2.<plugin>.<feature>` per applied feature; one `host.<id>.svc.<plugin>.<feature>.<name>` per feature service facet; one `host.<id>.prov.<plugin>.<type>` per offered provisioner |

<term id="host_id" aliases={["host id"]}>
A host's identity: 32 lower-case hexadecimal digits that never change, unlike its name.
</term>

<rule id="one_node_per_machine" refs={[system.server, extensible]}>
<must>open no Sparrow node but `rookery` on the server and `host.<id>` on each host</must>
<then>a facet's name tells a caller which machine serves it</then>
</rule>

<rule id="identity_from_call" refs={[system.server, api_first]}>
<must>take the caller's identity from the call's context, never from a parameter</must>
</rule>

<rule id="no_assumed_client" refs={[system.server, api_first]}>
<must_not>answer a call with a prompt, a redirect or an instruction to open a link</must_not>
<then>a script, an agent and a console get the same answers</then>
</rule>

<rule id="long_work_is_a_job" refs="system.server">
<must>answer a call that starts long work with a job id at once, and report the work's progress, log and result through `rookery.jobs.watch`</must>
</rule>

<rule id="status_errors" refs={[system.server, api_first]}>
<must>report every failure as a Sparrow status code with an error detail that says what to do next</must>
</rule>

<rule id="console_aggregates" refs={[system.server, api_first]}>
<must>keep aggregates that only a user interface needs in `rookery.console`, and let nothing else depend on them</must>
</rule>

<rule id="control_path" refs={[system.server, survives_failures]}>
<must>carry control, applying, provisioning, profiles and roll-outs, from a client through the hub to the server, which calls the host as `node:rookery` with the caller's context, so the hub checks both</must>
</rule>

<rule id="data_path" refs={[system.hub, survives_failures]}>
<must>carry data paths, terminals, files, logs, port forwards and feature actions, from a client through the hub to the host directly, never through the server</must>
<then>a restart of the server drops none of them; the server decides who may use them through the grants it writes</then>
</rule>

<rule id="contract_conformance" refs={[system.server, extensible]}>
<must>publish every facet with the interface document it implements, and declare no method it has no handler for</must>
</rule>
