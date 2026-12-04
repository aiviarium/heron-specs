# Feature facets and actions {#features}

<rule id="feature_facets" refs="system.host_daemon">
<must>publish, after an apply that succeeds, one facet `host.<id>.f.<plugin>.<feature>` per applied feature, implementing `rookery.feature@1` with the feature's state and its actions</must>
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
