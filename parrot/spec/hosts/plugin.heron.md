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

<rule id="requires_plugin_releases" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>require the Rookery capability `plugin-releases`, so that Rookery refuses to review or install the plugin on a release that can't give it the version, the release's files address and the recorded SHA-256 sums of the plugin's source</must>
<then>an older Rookery says what it lacks, and never applies the feature with the variables missing</then>
</rule>

<rule id="installs_release_binary" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>install the release's service binary for the host's system, from the files address of the plugin's source, checked against the source's recorded SHA-256, and keep the binary of the version before for one apply</must>
<then>a host runs exactly the build that was released, the plugin and the binary are one version, and installing needs neither a clone, a package install nor a build</then>
</rule>

<rule id="release_source_needed" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<when>the plugin's source doesn't follow releases</when>
<must>fail the apply of the feature, saying that the service is installed from a release and that the Parrot repository has to be added as a plugin source that follows releases</must>
<then>an apply never starts a service from code that was never released</then>
</rule>

<rule id="no_old_checkout" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>remove the checkout of an earlier version of the plugin from the host when it installs the binary</must>
</rule>

<rule id="config_from_rookery" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>read the feature's config from the environment Rookery sets for a feature service, as one JSON document with no secrets, and take a changed config as a restart</must>
</rule>

<rule id="config_fields" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>offer in the `service` feature two settings, whether to offer the [fake provider](#providers.fake.fake_provider) and how many turns to run at once, offer no fake provider unless asked, and let no setting name a ref, a version or a commit</must>
<then>the plugin's source decides which release runs, and a profile only chooses how</then>
</rule>

<rule id="host_state_is_agents" refs={[system.service, runs_on_rookery_hosts]}>
<must>keep the service's store in the agent account's state folder on the host</must>
<then>sessions outlive restarts of the service and of the host</then>
</rule>

<rule id="host_sessions_by_account" refs={[system.service, one_contract]}>
<must>reach the host's own facet, when the host started it, on the session it already has, through the node the host names</must>
<then>a service on a node of its own, which has no host, offers nothing that needs one</then>
</rule>
