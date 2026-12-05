# Install, upgrade and uninstall {#lifecycle}

<rule id="review_first" refs="system.server">
<must>evaluate a plugin before installing it and return its manifest and definition with their digest, and install or accept only the digest that was reviewed, evaluating again in the job</must>
</rule>

<rule id="sandbox" refs="system.plugin_runtime">
<must>evaluate a definition with no network, files, processes or environment, importing only the SDK and the plugin's own files, within 10 seconds and 512 MB, and stop it when either runs out</must>
</rule>

<rule id="sandbox_jail" refs="system.plugin_runtime">
<must>run each evaluation in an operating-system jail of its own, with no privileges, separate mount, process and network namespaces, only the runtime, the sandbox's own files and a read-only copy of the plugin's folder visible, and a private temporary directory</must>
</rule>

<rule id="sandbox_links" refs="system.plugin_runtime">
<must>refuse a link in the plugin's folder that resolves outside it, before any of its files is read</must>
</rule>

<rule id="sandbox_fail_closed" refs="system.plugin_runtime">
<must>refuse to evaluate when the jail can't be made, and say what to install, rather than evaluate without it; an operator's explicit, logged setting for developing the sandbox itself may allow it</must>
</rule>

<rule id="stored_definition" refs="system.server">
<must>keep the exact definition installed, with its version, source and commit, and read that stored definition for profiles, catalogues, clients and every apply</must>
</rule>

<rule id="profile_migration" refs="system.server">
<when>a newer commit of a plugin is accepted</when>
<must>check every profile that lists one of its features against the new definition, carry values that no longer fit over with the plugin's migration into a new profile revision, and refuse the upgrade where it has none</must>
</rule>

<rule id="data_migration" refs="system.server">
<must>change a plugin's collections only by its data migration's steps, run before the new collections apply, and refuse a change the new definition can't make by adding</must>
</rule>

<rule id="uninstall" refs="system.server">
<must>refuse to uninstall a plugin while a profile lists one of its features, and otherwise remove its grants, record, collections, webhooks and published interface documents and fail its waiting jobs</must>
</rule>

<rule id="published_interfaces" refs="system.server">
<must>publish an installed and enabled plugin's interface documents to the hub so feature services may claim them and clients may look them up, keep publishing the interface documents of every version an upgrade brought while it remains installed and enabled, and remove them when the plugin is disabled or uninstalled</must>
<then>hosts still running an earlier feature service stay valid after a plugin upgrade until apply updates them</then>
</rule>
