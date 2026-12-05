# Server and client code {#code}

<rule id="worker_per_plugin" refs="system.plugin_runtime">
<must>run each plugin's server code apart from the others' and from the server's</must>
</rule>

<rule id="tokens_per_call" refs="system.plugin_runtime">
<must>give each call of a plugin's server code a token carrying the plugin's permissions, and answer a facet those permissions don't grant with permission denied</must>
</rule>

<rule id="plugin_facets" refs="system.server">
<must>publish a plugin's facets under `rookery.p.<plugin>`, and accept no name outside that prefix</must>
</rule>

<rule id="job_kinds_prefixed" refs="system.plugin_runtime">
<must>let a plugin register job kinds only under its own id</must>
</rule>

<rule id="client_modules" refs="system.server">
<must>publish a plugin's client code as a web module of its own, `rookery.p.<plugin>.client`, built from that plugin's code alone</must>
</rule>

<rule id="without_runtime" refs="system.server">
<while>the plugin runtime can't run</while>
<must>run without plugins' code and live documents, and say so</must>
</rule>

<rule id="server_code_restarts" refs="system.plugin_runtime">
<when>a plugin's server code ends by itself</when>
<must>start it again after a wait that grows with each end, count the ends of the last ten minutes in the plugin's `restarts` that `rookery.plugins` answers, and fail the plugin, with the cause, when it ends a sixth time within them</must>
<then>a plugin that crashes now and then keeps working, one that keeps crashing stops and says why, and a client sees which plugins are unsteady</then>
</rule>
