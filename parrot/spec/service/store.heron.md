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

<rule id="restart_lists_stopped" refs={[system.store, sessions.durable_sessions]}>
<must>list every session as stopped, with its history, after the service restarts, and keep no request, since a request belongs to a CLI that ran</must>
</rule>
