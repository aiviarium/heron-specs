# Profiles and applying {#profiles}

<term id="profile">
A numbered revision of what a host should be: its [host type](#hosts.hosts.host_type), the
role's settings and a list of feature instances, each a value of its feature's
configuration type. A host without one has revision 0, from its type.
</term>

<term id="feature">
What a plugin adds to a host: packages, tasks, units and a script, a typed configuration,
actions and the provisioner types it offers.
</term>

<rule id="apply_on_host" refs="system.host_daemon">
<must>apply a host on the host itself, from a bundle the server streams to it, and stream the run's output back as the job's log</must>
</rule>

<rule id="config_checked" refs="system.server">
<must>check a profile's feature values against each feature's configuration type, filling every declared default, and report problems at the fields they concern</must>
</rule>

<rule id="rollout_batches" refs="system.server">
<must>roll a profile out to at most four hosts at a time, each as a job of its own under the roll-out</must>
</rule>

<rule id="no_dropped_provisioner" refs="system.server">
<must>refuse an apply that would remove a provisioner that machines still use</must>
</rule>

<rule id="secrets_delivered" refs="system.server">
<must>deliver a feature's secret configuration fields with the apply, and keep them out of the host's record and every facet's state</must>
</rule>
