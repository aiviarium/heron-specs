# Feature facets and actions {#features}

<rule id="feature_facets" refs="system.host_daemon">
<must>publish, after an apply that succeeds, one facet `host.<id>.f2.<plugin>.<feature>` per applied feature, implementing `rookery.feature@1` with the feature's state, its actions and the types and sigils reachable from those actions, never its `Config`</must>
<then>configuration changes can't affect wire compatibility, and `.f2.` serves as a one-time cutover from earlier `max+1` numbering after which old `.f.` facets simply disappear as hosts update</then>
</rule>

<rule id="feature_id_ranges" refs="system.host_daemon">
<must>assign feature-defined type, sigil, service, method and error IDs from fixed ranges starting at 1000, while `rookery.feature@1` stays below 1000</must>
<then>growing `rookery.feature@1` never renumbers a feature's own IDs</then>
</rule>

<rule id="feature_facet_version" refs="system.host_daemon">
<must>publish each composed feature facet at the plugin's own version, and remove and re-add the facet when a major version change occurs</must>
<then>a live major upgrade allocates a fresh facet ID rather than failing schema compatibility on the previous major facet</then>
</rule>

<rule id="discover_by_interface" refs="system.client">
<must>find feature facets by the `rookery.feature` interface they implement, never by facet name</must>
</rule>

<rule id="shared_definitions" refs="system.host_daemon">
<must>keep everything about the host out of a feature facet's definition, so identical features on many hosts share one definition and differ only by name</must>
</rule>

<rule id="actions_are_methods" refs="system.host_daemon">
<must>offer each action of a feature as a method of its facet, whose input is a typed struct and whose output is a line stream, or a byte stream for one that runs in a terminal</must>
</rule>

<rule id="action_runs_script" refs="system.host_daemon">
<when>an action is called</when>
<must>run the feature's script as the agent account, or as root for an action that requires `manage`, with the action's name and its input's fields in their order as arguments, stream its output, and fail the call with failed precondition after the output when the script exits non-zero</must>
</rule>

<rule id="dynamic_choices" refs="system.host_daemon">
<must>offer a field's choices from the output lines of the action of the same feature it names, once the feature is applied</must>
</rule>

<rule id="provisioner_offers" refs="system.host_daemon">
<must>publish `host.<id>.prov.<plugin>.<type>`, after an apply that succeeds, for each type a feature offers that the host has a ready engine for, and no other</must>
<then>an engine that can't run virtual machines offers none</then>
</rule>

<term id="feature_service" aliases={["feature service"]}>
A long-running program declared by a feature that the host daemon runs over standard input and
output as the Sparrow client, publishing its facets under the host's node while the feature is
applied.
</term>

<rule id="feature_service_facets" refs="system.host_daemon">
<must>run each applied feature's [feature service](#applying.features.feature_service) as its chosen account (`agent` by default, or `root`) over standard input and output, publish each declared facet as `host.<id>.svc.<plugin>.<feature>.<name>` under the host's grants, forward every call with the caller's principal, groups and context as set by the hub, and allow the service to call the host's own facet over the same pipe as its account</must>
</rule>

<rule id="feature_service_environment" refs="system.host_daemon">
<must>start each [feature service](#applying.features.feature_service) with `ROOKERY_FEATURE` set to `<plugin>/<feature>`, `ROOKERY_NODE` to the host's node and `ROOKERY_CONFIG` to the feature's config as one JSON object: a key for each field the last good apply recorded, with the profile's values and the defaults of the fields it left out, no key for an optional field without a value, and never a field marked secret</must>
<then>one command serves every host, and a service reads what differs from its config</then>
</rule>

<rule id="feature_service_interfaces" refs="system.host_daemon">
<must>publish a [feature service](#applying.features.feature_service) facet that claims an interface only once the hub holds that interface document, logging any refused claim and continuing with the remaining facets</must>
</rule>

<rule id="feature_service_lifecycle" refs="system.host_daemon">
<must>start each [feature service](#applying.features.feature_service) after a successful apply and on daemon restart, withdraw its facets and restart it with backoff from 1 second up to 1 minute when it exits, restart it when an apply changes its command, account, facets, the feature's config or the plugin version, and stop its process group with `SIGTERM` then `SIGKILL` after 5 seconds when the feature is no longer applied or the daemon stops</must>
</rule>
