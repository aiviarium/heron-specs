# Connections {#connections}

Accounts at outside services: each of a type, with a plain config and named secrets. The
backend keeps the config as it is and the secrets [sealed](#storage.sealing.sealed_value),
together.

<term id="connection">
An account at an outside service: its UUIDv7 id, type, name, scope (`global`, `space` or
`user`), its space or owner, its config, the names of its secrets, who made it and when.
</term>

<rule id="connection_name_unique" refs="system.backend">
<must>refuse as [exists](#storage.backend.outcomes.exists) a [connection](#storage.connections.connection) whose name another of the same type, scope and space or owner has, comparing names after Unicode simple case folding</must>
</rule>

<rule id="secrets_sealed_together" refs="system.backend">
<must>keep a connection's secrets sealed as one value bound to the connection, and change them only together with the names it lists</must>
</rule>

<rule id="secrets_by_name" refs="system.backend">
<must>answer a connection's secrets only to the server, and list only their names to anyone else</must>
</rule>

<rule id="connection_types_kept" refs="system.backend">
<must>keep the types of connection that namespaces declare, and remove a namespace's types when it is uninstalled, with its connections when it is uninstalled with its data</must>
</rule>
