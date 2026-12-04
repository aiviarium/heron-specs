# Connecting {#connection}

A service connects in one of two ways, and serves the same facet in both.

<rule id="dial_the_hub" refs={[system.service, one_facet_per_machine]}>
<must>dial the hub it is given as the node it is named, with a link credential, publish its facet under the node's id or a name that starts with it, and dial again after every session that ends, waiting from half a second up to 30 seconds with jitter between tries</must>
<then>many services don't dial a restarted hub at the same moment, and a hub that comes back finds every service again</then>
</rule>

<rule id="serve_a_parent" refs={[system.service, one_facet_per_machine]}>
<must>when a parent process started it, serve on standard input and output as the Sparrow client, name its facet `parrot` unless told another name, write its log to standard error, leave standard output to the session, and end when the parent ends the session</must>
<then>a host's daemon can run the service as a child and publish its facet under the host's own node, in the way a [feature service](#rookery.applying.features.feature_service) is published</then>
</rule>

<rule id="credential_off_the_command_line" refs={[system.service, one_facet_per_machine]}>
<must>take the node's link credential from a file or from the environment, and never from its arguments</must>
<then>it never shows in a process list or a log</then>
</rule>

<rule id="stop_on_signal" refs={[system.service, agents_where_code_is]}>
<must>on SIGINT or SIGTERM stop every agent CLI it started and end</must>
</rule>
