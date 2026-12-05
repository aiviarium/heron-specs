# Schedules {#schedules}

Schedules start jobs: by a cron expression read in a time zone, or every so many seconds. A
schedule belongs to a [namespace](#storage.backend.namespace) and starts jobs of that
namespace's kinds as the principal that made it.

<term id="firing">
A time at which a schedule is due to start its job.
</term>

<rule id="schedule_limits" refs="system.backend">
<must>keep at most 100 schedules per namespace, each with a name unique in it, refuse an interval shorter than a second or longer than a year, and refuse a job of another namespace's kind as [invalid](#storage.backend.outcomes.invalid)</must>
</rule>

<rule id="fire_atomically" refs="system.backend">
<must>enqueue the jobs of a schedule's due [firings](#storage.schedules.firing) and move its next firing on in one [write](#storage.backend.write)</must>
<then>a firing is never lost and never starts its job twice, even when the runner stops in between</then>
</rule>

<rule id="firing_key" refs="system.backend">
<must>enqueue each firing's job under an idempotency key made of the schedule's id and the firing's time</must>
</rule>

<rule id="fire_once_concurrently" refs="system.backend">
<must>let one writer at a time fire a schedule, and let another writer pass over it rather than wait</must>
</rule>

<rule id="open_job_skips" refs="system.backend">
<must>start no job for a schedule while the last job it started hasn't ended</must>
</rule>

<rule id="missed_firings" refs="system.backend">
<must>start one job for each due firing, at most the latest 100, when the schedule says `all`; and otherwise one job for the latest firing at most 90 seconds late, plus, when it says `once`, one job for the firings later than that</must>
</rule>

<rule id="broken_schedule_stops" refs="system.backend">
<must>disable a schedule whose next firing can no longer be computed, such as one whose time zone is gone</must>
</rule>

<rule id="forget_schedules" refs="system.backend">
<must>remove a namespace's schedules when it is uninstalled</must>
</rule>
