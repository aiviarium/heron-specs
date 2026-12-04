# The Rookery plugin {#plugin}

<rule id="plugin_in_parrot_repo" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>keep the plugin that installs the service in Parrot's own repository, and give it a feature, `service`, so that a host gets the service by adding the feature to a profile</must>
<then>[Rookery](#rookery.applying.features.feature_service) names no agent product, and a new version of Parrot reaches hosts with a new version of the plugin</then>
</rule>

<rule id="one_node_per_host" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>run as a feature service of the host, on standard input and output, as the account the agent CLIs are signed in as, and not dial the hub</must>
<then>the host's node publishes the facet, [Rookery's grants](#rookery.applying.features.feature_service) decide who may call it, and clients find it by the hash of the interface it implements</then>
</rule>

<rule id="plugin_brings_interface" refs={[system.rookery_plugin, one_contract]}>
<must>bring the interface document with the plugin, so that the hub accepts the facet's claim for as long as the plugin is installed and enabled</must>
</rule>

<rule id="pinned_ref" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>run the commit the plugin pins unless a feature's `ref` names another, and fail an apply that asks for a feature the pinned code lacks, saying so</must>
<then>an apply never starts a service that silently ignores its config</then>
</rule>

<rule id="install_without_scripts" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>install packages as root without running their lifecycle scripts, build what needs a build as the agent account, fetch a pinned Bun and check its checksum</must>
<then>installing never runs a package's code as root</then>
</rule>

<rule id="config_from_rookery" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>read the feature's config from the environment Rookery sets for a feature service, as one JSON document with no secrets, and take a changed config as a restart</must>
</rule>

<rule id="config_fields" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>offer in the `service` feature three settings: the `ref` to run, the agents in terminals to offer as `ID=COMMAND`, and whether to offer the [fake provider](#providers.fake.fake_provider); and offer no agent in a terminal and no fake provider unless asked</must>
</rule>

<rule id="host_state_is_agents" refs={[system.service, runs_on_rookery_hosts]}>
<must>keep the service's store in the agent account's state folder on the host</must>
<then>sessions outlive restarts of the service and of the host</then>
</rule>

<rule id="host_sessions_by_account" refs={[system.service, one_contract]}>
<must>reach the host's own facet, when the host started it, on the session it already has, through the node the host names</must>
<then>a service on a node of its own, which has no host, offers nothing that needs one</then>
</rule>
