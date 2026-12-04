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

<rule id="signed_client_modules" refs="system.server">
<must>publish a plugin's client code as a web module signed by a key of its own, certified for the plugin's prefix under the hub's web root key</must>
</rule>

<rule id="without_runtime" refs="system.server">
<while>the plugin runtime can't run</while>
<must>run without plugins' code and live documents, and say so</must>
</rule>
