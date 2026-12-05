# Prompts, the queue and interrupts {#prompts}

A [turn](#principles.turn) runs from a prompt until the agent stops, and ends `completed`,
`interrupted` or `failed`.

<rule id="idle_prompt_starts_turn" refs={[system.runtime, steerable_turns]}>
<while>a session has no turn running</while>
<must>start a turn with every prompt, whatever its delivery</must>
</rule>

<rule id="delivery_while_running" refs={[system.runtime, steerable_turns]}>
<while>a turn runs</while>
<must>treat a prompt by its delivery: `auto` steers when the provider has the `steer` feature and queues otherwise, `queue` waits until the turn ends, `steer` joins the running turn and fails with `unimplemented` when the provider can't, and `interrupt` interrupts the turn and runs the prompt next</must>
</rule>

<rule id="change_after_accept" refs={[system.runtime, one_contract]}>
<must>change a session for a prompt, a steer, an interrupt or new settings only once its agent has taken it, and leave the session as it was, with the error, when the agent refuses</must>
<then>no item, queue entry, setting or request shows what the agent never got</then>
</rule>

<rule id="runtime_owns_queue" refs={[system.runtime, one_contract]}>
<must>keep the queue of prompts itself, and never leave queueing to a provider</must>
<then>a prompt behaves the same whichever agent runs the session</then>
</rule>

<rule id="interrupt_pauses_queue" refs={[system.runtime, steerable_turns]}>
<must>on an interrupt, interrupt the running turn and pause the queue, and let the next prompt join the end of the queue and resume it</must>
<then>an interrupted person's pending messages don't start on their own</then>
</rule>

<rule id="queue_paused_by_stop" refs={[system.runtime, steerable_turns]}>
<must>pause the queue when the session stops and when a restart of the service finds it waiting, and pause it behind a prompt its agent did not take, failing that prompt's turn and showing the reason as the session's error</must>
<then>prompts behind one that fails don't fail the same way one after another, and none starts without a person looking</then>
</rule>

<rule id="resume_queue" refs={[system.runtime, steerable_turns]}>
<must>run a paused queue on request: start the CLI again when it doesn't run, send the first prompt, and fail with `failed_precondition` when no prompt waits and with the reason when the agent does not take the prompt</must>
</rule>

<rule id="unqueue" refs={[system.runtime, steerable_turns]}>
<must>take a queued prompt out of the queue on request and mark its item `cancelled`, and fail with `failed_precondition` when the prompt was already sent</must>
</rule>

<rule id="prompt_states" refs={[system.runtime, steerable_turns]}>
<must>mark a prompt's item `queued` while it waits, `sent` once the agent has it, `steered` when it joined a running turn and `cancelled` when it was taken out</must>
</rule>

<rule id="prompt_contents" refs={[system.runtime, one_contract]}>
<must>carry with a prompt its text, the images and files attached to it and the context it was sent with, and pass attachments only to providers with the `images` or `files` feature</must>
</rule>

<rule id="turn_usage" refs={[system.runtime, one_contract]}>
<must>give a turn the tokens it used, and the cost and context use where the provider reports them, and report a session's usage so far</must>
</rule>
