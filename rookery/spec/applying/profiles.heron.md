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

<rule id="secrets_sealed" refs="system.server">
<must>keep the value of each feature configuration field marked secret sealed with the server's key, apart from the profile and its revisions, and forget it when the profile no longer lists the feature or the host is removed</must>
</rule>

<rule id="secrets_not_returned" refs="system.server">
<must>answer a read of a profile, one of its revisions, a check or a write with only the names of the secret fields that have a value, in a field added to the feature's use, and never a secret's value, to any caller and at any access level</must>
</rule>

<rule id="secrets_written" refs="system.server">
<must>take a secret from a write as text that sets it, empty text that clears it, or an absent field that keeps the value the profile has, ignore the names a caller sends as set, and check a profile that leaves out a secret the host has as having it</must>
</rule>

<rule id="secrets_delivered" refs="system.server">
<must>deliver a feature's secret configuration fields with the apply, from the seal into the feature's task variables over the apply's own request and nowhere else, and keep them out of the host's record, every facet's state, a feature service's `ROOKERY_CONFIG`, and every log, job result and event</must>
</rule>
