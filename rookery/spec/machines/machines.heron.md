# Provisioners and machines {#machines}

<term id="provisioner">
A facet of the nest that offers it, implementing `rookery.provisioner@1`: containers or
virtual machines on an engine the nest runs.
</term>

<rule id="typed_create" refs="system.host_daemon">
<must>take a machine kind's create arguments as the input struct of a create method the provisioner facet adds, so a capability is a method that exists</must>
</rule>

<rule id="arguments_checked" refs="system.hub">
<must>check a machine's create arguments against the provisioner facet's struct before the job starts</must>
</rule>

<rule id="provisioners_not_registry" refs="system.server">
<must>list provisioners from the hub's facets that implement the interface, with the caller's level, and store only machines and the facet that holds each</must>
</rule>

<rule id="machine_joins" refs="system.host_daemon">
<must>give a new machine the nest's own program and a one-time invite through the engine's API, have it join, and apply its profile</must>
</rule>

<rule id="endpoints_streamed" refs="system.host_daemon">
<must>dial a machine's endpoints itself and hand them to the caller as byte streams through the hub</must>
</rule>
