# Requests {#requests}

When an agent asks a person something, the turn waits, and the session's state is `waiting`.

<rule id="request_kinds" refs={[system.runtime, steerable_turns]}>
<must>give a [request](#principles.request) one of these bodies: an `approval` to go ahead with a tool call, a command, file changes, a host or a plan, with its choices, each having an intent and how long it holds; `question` with one or more questions and their options, whether more than one may be chosen and whether an answer of one's own is taken; `input` for free text; and `auth` to sign in at a link with a code</must>
</rule>

<rule id="answer_first_wins" refs={[system.runtime, steerable_turns]}>
<must>take answers to a session one at a time, close a request with the first answer its agent takes, record who gave it, and fail a later answer with `aborted`</must>
</rule>

<rule id="answer_delivered" refs={[system.runtime, steerable_turns]}>
<must>leave a request open when its agent does not take the answer, and fail the call with `failed_precondition`</must>
<then>the request can be answered again, and a turn never waits on a request that no longer shows</then>
</rule>

<rule id="answer_fits" refs={[system.runtime, steerable_turns]}>
<must>fail an answer that doesn't fit its request with `invalid_argument`, and accept with a denial a message for the agent</must>
</rule>

<rule id="requests_cancelled" refs={[system.runtime, steerable_turns]}>
<must>cancel the requests still open when the turn is interrupted or ends</must>
</rule>

<rule id="requests_cancelled_on_restart" refs={[system.runtime, steerable_turns]}>
<must>close the requests that were open when the service stopped as cancelled when it starts again</must>
<then>a request belongs to the CLI that asked it, and that CLI ended with the service</then>
</rule>

<rule id="open_requests_listed" refs={[system.runtime, steerable_turns]}>
<must>list the open requests of every session, or of one, and show them to every watcher of the session</must>
<then>a client that joins late can still answer</then>
</rule>

<rule id="closed_requests_pruned" refs={[system.runtime, steerable_turns]}>
<must>keep only the most recent requests that were answered or cancelled, and start a watcher over, with `reset`, when it is behind one that was dropped</must>
<then>a session's requests don't grow with its age, and no watcher keeps a request open that its session has closed</then>
</rule>
