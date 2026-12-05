# Sources {#sources}

`magpie.sources` keeps what people do around code, whichever provider holds it: repositories,
change requests, statuses, actions and a timeline. A repository is registered as a provider's
facet and a locator; a folder source is a facet and a path.

<term id="folder_source" aliases={["folder source"]}>
A source that names a folder by the facet that serves its files and an absolute path on it.
</term>

<rule id="folder_by_facet" refs="system.server">
<must>keep a [folder source](#node.sources.folder_source) as a facet name that follows Sparrow's grammar and an absolute path, and never call or resolve the facet</must>
<then>the client picks the facet by the interface it implements, and the hub and the facet decide who may read the files</then>
</rule>

<rule id="folder_visibility" refs="system.server">
<must>show a folder source to whoever may view its space</must>
</rule>

<rule id="missing_facet_kept" refs="system.server">
<must>keep a folder source whose facet no longer exists</must>
<then>the client shows it as unreachable, like a source the caller can't reach</then>
</rule>

<rule id="providers_by_clients" refs="system.client">
<must>find the facets of version-control providers and of files itself, by interface hash, rather than asking Magpie for them</must>
</rule>
