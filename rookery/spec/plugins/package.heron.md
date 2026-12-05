# The package {#package}

<term id="plugin">
A folder with a manifest, a definition written with Rookery's SDK, its tasks, scripts and a
guide, and optionally server and client code.
</term>

<term id="definition">
What evaluating a plugin's definition gives: its features, collections, settings, connection
types, schedules, webhooks, space kinds, interface documents and migrations, as Sparrow types and
documents.
</term>

| Permission     | Allows                                                     |
| -------------- | ---------------------------------------------------------- |
| `machines:apply` | Features that are applied to hosts                       |
| `data`         | Collections and the data service                           |
| `sql`, `sql:direct` | Raw SQL on its own collections                        |
| `storage`      | The storage service                                        |
| `jobs`         | Jobs and job handlers                                      |
| `webhooks`     | Inbound webhooks                                           |
| `secrets:read` | Reading secrets                                            |
| `hosts:view`   | Reading hosts                                              |
| `people:view`  | Listing people                                             |

<rule id="manifest_checked" refs="system.server">
<must>refuse a manifest with unknown or malformed fields, and let `requires` name a `rookery` plugin API range and Rookery capabilities such as `plugin-sources` for `rookery_plugin_source_*`</must>
</rule>

<rule id="requires_supported_rookery" refs="system.server">
<when>a plugin's manifest requires a Rookery plugin API range this release is outside of or a capability this release lacks</when>
<must>still list the plugin when checking sources, mark its review as refused with the unmet version or capability and fail any install or upgrade with that reason</must>
</rule>

<rule id="definition_within_permissions" refs="system.server">
<must>check a [definition](#plugins.package.definition) against the plugin's permissions, so features need `machines:apply`, collections `data` and webhooks `webhooks`</must>
</rule>

<rule id="permissions_in_words" refs="system.server">
<must>describe every permission in plain words wherever a plugin is reviewed</must>
</rule>

<rule id="typed_contributions" refs="system.server">
<must>take every configuration, action input and setting a plugin contributes as a Sparrow type, and check values by encoding them with it</must>
</rule>

<rule id="interface_documents" refs="system.server">
<must>read any Sparrow interface documents listed in a [definition](#plugins.package.definition) from files inside the plugin's folder during evaluation so they are reviewed with it, allow at most 16 documents per plugin and at most 256 KiB per document, refuse duplicate name-and-version pairs, and refuse any interface named `rookery`, `sparrow` or starting with `rookery.` or `sparrow.`</must>
</rule>

<rule id="digest" refs="system.server">
<must>review a plugin as a digest over its manifest, its evaluated definition and every file of its folder but its signature</must>
</rule>

<rule id="signatures" refs="system.server">
<while>a source has trusted keys</while>
<must>install from it only plugins whose digest one of those keys signed with Ed25519</must>
</rule>

<rule id="sources_pinned" refs="system.server">
<must>record a source, a folder or a git repository, by the commit read, and install a newer commit only when someone accepts it</must>
</rule>

<rule id="builtins_trusted" refs="system.server">
<must>ship its built-in plugins with their evaluated definitions and trust them as part of the release, so a server runs them without the plugin runtime</must>
</rule>
