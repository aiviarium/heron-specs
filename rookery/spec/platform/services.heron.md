# Services {#services}

The platform's services, each one facet of the node `rookery` with an interface of its own.

| Facet                 | Offers                                                                                                  |
| --------------------- | ------------------------------------------------------------------------------------------------------- |
| `rookery.data`        | Collections of typed rows, a structured filter, live queries and a change feed as streams, references, history, search, and raw SQL for plugins allowed it |
| `rookery.entities`    | Entities by URI scheme, resolved and searched across every collection and service that registers a scheme |
| `rookery.documents`   | Rich-text documents attached to entities, with live collaborative editing, versions and conversion between Markdown, structured content and text |
| `rookery.jobs`        | Jobs, leases and their logs, followed with `watch`                                                      |
| `rookery.topics`      | Durable topics with subscriptions, acknowledgements and dead letters, for services                      |
| `rookery.events`      | At-most-once events                                                                                     |
| `rookery.notify`      | Each person's inbox of notifications, with answers, read state, muted kinds and a live stream            |
| `rookery.schedules`   | Schedules that queue jobs                                                                               |
| `rookery.settings`    | Settings resolved through layered scopes ([settings](#identity.settings))                               |
| `rookery.storage`     | Revisioned values by namespace                                                                          |
| `rookery.secrets`     | Sealed values ([storage and secrets](#platform.secrets))                                                |
| `rookery.blobs`       | Content-addressed files                                                                                 |
| `rookery.connections` | Typed connections to outside services, their secrets sealed                                             |
| `rookery.spaces`      | Spaces: personal, team and project spaces and the kinds plugins contribute ([projects](#projects))     |
| `rookery.audit`       | The audit log of changes that need one                                                                  |
| `rookery.users`       | People, groups and the identity provider's directory ([identity](#identity))                            |

<rule id="live_documents" refs="system.server">
<must>merge an edit made through `edit` with the live edits of every open replica of the document, and keep a version when asked and before each restore</must>
<then>a server-side change and the people editing the document never lose each other's work</then>
</rule>

<rule id="document_access" refs="system.server">
<must>give a document the grants of the entity it is attached to, and require `use` to edit and `manage` to delete it</must>
</rule>

<rule id="mentions_notify" refs="system.server">
<when>a document gains a mention of a person</when>
<must>notify that person once, in the documents service, not in each plugin</must>
</rule>

<rule id="muted_kinds" refs="system.server">
<must>put a notification in a person's inbox unless they muted its kind, and send the sender an event when the person answers it</must>
</rule>

<rule id="answer_once" refs="system.server">
<must>accept one answer per notification and refuse a second</must>
</rule>

<rule id="plugin_collections_apart" refs="system.server">
<must>keep each plugin's collections apart from Rookery's own and from other plugins', and let a plugin reach only its own through the data service</must>
</rule>

<rule id="webhooks_listener" refs="system.server">
<must>listen for plugins' inbound webhooks only when the server's configuration names an address for them</must>
<then>a server has no public port by default</then>
</rule>
