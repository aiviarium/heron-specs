# Leadership and jobs {#leadership}

Several servers may share one database, for a standby. Exactly one of them leads.

<term id="leader">
The one server that holds the database's leader lock: only it links to the hub, runs jobs
and runs the server's loops.
</term>

<rule id="one_leader" refs="system.server">
<must>lead only while it holds the database's leader lock on a connection of its own, check that connection every second, and step down when a check takes longer than 3 seconds</must>
</rule>

<rule id="standby_silent" refs="system.server">
<while>another server leads</while>
<must_not>link to the hub</must_not>
<then>a standby never replaces the leader's session, since a node that links again supersedes its old session</then>
</rule>

<rule id="takeover_order" refs="system.server">
<when>a standby takes the lock</when>
<must>first restore from the database and the blob store what lives in local files, then link to the hub as `node:rookery` and start the job worker, then resume the loops that watch the hub, push mesh configuration and track host status</must>
</rule>

<rule id="interrupted_attempts" refs="system.server">
<when>the job worker starts</when>
<must>fail every attempt a previous leader left running as `job.interrupted`</must>
</rule>

<rule id="one_attempt_applies" refs="system.server">
<must>run applies, roll-outs and provisioning with one attempt, and never rerun an interrupted one by itself</must>
<then>a person decides whether to apply again</then>
</rule>

<rule id="retries" refs="system.server">
<must>retry a failed attempt of any other kind of job after a wait that doubles each time, unless the error is permanent</must>
</rule>

<rule id="unhandled_jobs_wait" refs="system.server">
<while>no handler is registered for a job's kind</while>
<must>keep the job queued</must>
<then>a plugin's webhooks and schedules queue jobs while the plugin is down, and they run when it comes back</then>
</rule>
