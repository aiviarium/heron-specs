# The facet {#facet}

A service publishes its [facet](#principles.facet) in the Sparrow handshake, as every node does,
and answers the calls the hub forwards.

<rule id="one_facet" refs={[system.service, one_facet_per_machine]}>
<must>publish one facet that implements `parrot.agents`, under the name its connection gives it, with the hash of the interface's document as its `implements`</must>
<then>the hub accepts the claim against the document it holds, and a client finds every machine's service by that hash whatever the facet is named</then>
</rule>

<rule id="three_services" refs={[system.service, one_facet_per_machine]}>
<must>group the facet's methods in three services: `Providers`, which lists the providers; `Sessions`, which starts, lists, prompts, configures, stops, removes, watches, attaches and sends on the queue of sessions, edits, moves and promotes queued prompts, and pages their history; and `Requests`, which lists and answers what agents ask</must>
</rule>

<rule id="principal_recorded" refs={[system.service, one_facet_per_machine]}>
<must>record the principal the hub sets on a call as the creator of a session it starts or attaches and as the one who answered a request</must>
<then>a client can show who started a session and who allowed an action, and the hub's grants on the facet alone decide who may call at all</then>
</rule>

<rule id="errors_by_status" refs={[system.service, one_contract]}>
<must>answer a call that cannot be done with the Sparrow status that says why: `not_found` for a session that isn't there, `invalid_argument` for a folder that doesn't exist or an answer that doesn't fit its request, `failed_precondition` for a provider that isn't ready, a prompt that was already sent or an answer its agent did not take, `unimplemented` for a delivery the provider can't make, and `aborted` for a request that was already answered or cancelled</must>
</rule>
