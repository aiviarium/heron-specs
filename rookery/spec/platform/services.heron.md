# Services {#services}

The platform's services, each one facet of the node `rookery` with an interface of its own.

| Facet                 | Offers                                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------- |
| `rookery.data`        | Collections of typed rows, a structured filter, live queries and a change feed as streams, references, history, search, and raw SQL for plugins allowed it |
| `rookery.entities`    | Entities by URI scheme, resolved and searched across every collection and service that registers a scheme |
| `rookery.documents`   | Rich-text documents and pages with live collaborative editing, versions and search ([documents](#platform.documents)) |
| `rookery.issues`      | Issues of keyed spaces, workflow states, boards, saved views, comments and history ([issues](#projects.issues)) |
| `rookery.messages`    | Space channels, direct and group conversations, threads, reactions, read state and retention ([messaging](#projects.messages)) |
| `rookery.jobs`        | Jobs, leases and their logs, followed with `watch`                                                      |
| `rookery.topics`      | Durable topics with subscriptions, acknowledgements and dead letters, for services                      |
| `rookery.events`      | At-most-once events                                                                                     |
| `rookery.notify`      | Each person's inbox of notifications, answers, read state and preferences ([notifications](#platform.notifications)) |
| `rookery.schedules`   | Schedules that queue jobs                                                                               |
| `rookery.settings`    | Settings resolved through layered scopes ([settings](#identity.settings))                               |
| `rookery.storage`     | Revisioned values by namespace                                                                          |
| `rookery.secrets`     | Sealed values ([storage and secrets](#platform.secrets))                                                |
| `rookery.blobs`       | Content-addressed files                                                                                 |
| `rookery.connections` | Typed connections to outside services, their secrets sealed                                             |
| `rookery.spaces`      | Spaces: personal, team and project spaces and the kinds plugins contribute ([projects](#projects))     |
| `rookery.audit`       | The audit log of changes that need one                                                                  |
| `rookery.users`       | People, groups and the identity provider's directory ([identity](#identity))                            |

<rule id="plugin_collections_apart" refs="system.server">
<must>keep each plugin's collections apart from Rookery's own and from other plugins', and let a plugin reach only its own through the data service</must>
</rule>

<rule id="webhooks_listener" refs="system.server">
<must>listen for plugins' inbound webhooks only when the server's configuration names an address for them</must>
<then>a server has no public port by default</then>
</rule>
