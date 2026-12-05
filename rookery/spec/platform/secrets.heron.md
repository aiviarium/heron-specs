# Storage and secrets {#secrets}

Rookery keeps its own secrets in the same secrets service it offers its features and plugins.

<rule id="sealed_values" refs="system.server">
<must>seal every secret value with AES-256-GCM under a key kept in a file outside the database, name the key by a short id in each sealed value, and bind the value to its row as associated data</must>
<then>a rekey can tell old values from new, and a value copied to another row doesn't open</then>
</rule>

<rule id="reseal_on_rename" refs="system.server">
<when>a secret is renamed or moved to another owner</when>
<must>seal it again for its new row</must>
</rule>

<rule id="secret_keys" refs="system.server">
<must>key a secret by its namespace, its owner, the namespace itself or a person's principal, and its name</must>
</rule>

<rule id="own_namespace_closed" refs="system.server">
<must>refuse every caller, administrators included, access to the secrets of namespace `rookery` through `rookery.secrets`</must>
<then>the mesh's online CA key and Rookery's other secrets never leave the server</then>
</rule>

<rule id="secrets_never_returned" refs="system.server">
<must_not>return a secret value from any read except to the plugin or part that declared it</must_not>
</rule>
