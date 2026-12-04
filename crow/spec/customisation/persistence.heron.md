# Semantic overrides and persistence {#persistence}

A person's navigation arrangement is stored as compact override data keyed by semantic
identifiers, layered on top of what modules contribute, and persisted on the hub with
local device fallback.

<term id="override_layer" aliases={["override layer"]}>
The structured delta recording a person's custom order per container, moved entries,
removed keys, custom groups, pinned shortcuts, open modes and collection display modes,
applied by the navigation model before any shell renders it.
</term>

<rule id="keyed_by_semantic_ids" refs={[system.kit, customisation.arrange_in_place]}>
<must>key every entry in the [override layer](#customisation.persistence.override_layer) by semantic node and container identifiers rather than positional indices, and apply the overrides in the navigation model so every layout, shortcut and palette sees the same arrangement</must>
</rule>

<rule id="survives_module_updates" refs={[system.kit, customisation.arrange_in_place]}>
<when>a module adds, reorders or removes nodes across an update</when>
<must>keep the person's saved order for surviving nodes, ignore stale identifiers cleanly and insert each newly introduced node directly after the node preceding it in the module's default order</must>
</rule>

<rule id="hub_client_keys" refs={[system.console, customisation.arrange_in_place]}>
<must>persist per-person preferences on the hub under Crow's client-owned setting keys (`client.crow.*`) as opaque JSON at user, member or space scope, excluding all `client.*` keys from Rookery's Settings pages</must>
<then>Rookery stores Crow's preferences without declaring or coupling to Crow</then>
</rule>

<rule id="device_fallback_and_reconciliation" refs={[system.kit, customisation.arrange_in_place]}>
<must>keep preferences on the local device per hub for immediate start-up and as fallback when the hub doesn't store client preferences; when the hub responds, adopt the hub's saved copy if present, upload the device copy if the hub has none, and never overwrite edits the person made before the hub answered</must>
</rule>
