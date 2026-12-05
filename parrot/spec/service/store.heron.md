# What the service keeps {#store}

<rule id="sessions_kept" refs={[system.store, sessions.durable_sessions]}>
<must>keep every session with its turns and items in a database in its state directory, in the interface's own encoding, so that what it holds has the interface's types and grows with them</must>
</rule>

<rule id="state_private" refs={[system.store, sessions.durable_sessions]}>
<must>create the state directory so that only its owner can read it, and likewise the database</must>
<then>the prompts and code they hold stay private to the account that runs the service</then>
</rule>

<rule id="memory_only" refs={[system.store, sessions.durable_sessions]}>
<while>an operator asks for sessions in memory only</while>
<must>keep nothing on disk</must>
</rule>

<rule id="writes_kept_until_committed" refs={[system.store, sessions.durable_sessions]}>
<must>keep a write until the database has committed it, wait for a lock that another connection holds, and report a write that failed and try it again</must>
<then>a busy database costs a delay, not the changes of a moment, and never ends the service</then>
</rule>

<rule id="queue_requests_kept" refs={[system.store, sessions.durable_sessions]}>
<must>keep with each session its queue of prompts, in order and with their attachments and context, its requests with their states, and the sequence number of its last change, and write a change to them together with that sequence number, in one transaction</must>
<then>a restart never finds a queue, a request or a sequence number that disagrees with the others</then>
</rule>

<rule id="clis_recorded" refs={[system.store, sessions.durable_sessions]}>
<must>record every CLI it starts, with its process and when that process started, as soon as the CLI runs, and forget it when it ends</must>
<then>a start after a crash knows which processes the service left behind</then>
</rule>

<rule id="restart_lists_stopped" refs={[system.store, sessions.durable_sessions]}>
<must>list every session as stopped, with its history, after the service restarts, and keep its queue, paused, so that what waited still waits</must>
<then>a person decides whether prompts written before a restart still make sense, and none is lost or sent unasked</then>
</rule>

<rule id="restart_cancels_requests" refs={[system.store, sessions.durable_sessions]}>
<must>close the requests that were open when the service stopped as cancelled, keep them in the session's requests, and offer them to nobody</must>
<then>what was asked is not lost, and nobody answers for a CLI that ended</then>
</rule>

<rule id="restart_ends_orphans" refs={[system.store, sessions.durable_sessions]}>
<must>end the process group of each recorded CLI that still runs when the service starts, once it has checked that the process is the one that was recorded and not a later one with the same number, and kill it when it does not end</must>
<then>a crash leaves no CLI using quota and ports with nobody to hear it, and no unrelated process is ended</then>
</rule>
