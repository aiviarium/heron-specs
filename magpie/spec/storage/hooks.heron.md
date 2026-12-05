# Hooks {#hooks}

Webhooks that a namespace declares: outside services deliver to them, and an accepted delivery
starts a job of the namespace.

<term id="delivery">
One request to a webhook, with what came and how it was answered: accepted, a duplicate, or
refused and why.
</term>

<term id="replay_key" aliases={["replay key"]}>
A hash of what a delivery's signature covers, which tells a delivery sent again from a new one.
</term>

<rule id="hook_limits" refs="system.backend">
<must>keep at most 50 webhooks per namespace, and their secrets [sealed](#storage.sealing.sealed_value)</must>
</rule>

<rule id="replay_once" refs="system.backend">
<must>accept a [delivery](#storage.hooks.delivery) of a webhook once per [replay key](#storage.hooks.replay_key), and answer it again as a duplicate without delivering it again, also when two arrive at the same time</must>
</rule>

<rule id="delivery_one_job" refs="system.backend">
<must>enqueue at most one job per accepted delivery, under an idempotency key made of the delivery's id, and forget the delivery's replay key when its job couldn't be enqueued</must>
<then>an outside service that sends again after a failure is heard</then>
</rule>

<rule id="deliveries_kept" refs="system.backend">
<must>remember accepted deliveries for 7 days, and keep the last 50 other deliveries of each webhook</must>
</rule>

<rule id="forget_hooks" refs="system.backend">
<must>remove a namespace's webhooks with their secrets and deliveries when it is uninstalled</must>
</rule>
