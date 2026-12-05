# Records and attaching {#records}

Agent CLIs keep their own [records](#principles.record) of sessions, such as transcripts. A
provider with the `attach` feature can read them.

<rule id="discover_records" refs={[system.provider, durable_sessions]}>
<must>list the records of every provider with the `attach` feature, newest first, with the provider's own id for it, the folder and title it has, when it last changed and the session it is attached as when it is attached, and narrow the list by provider, folder and a limit</must>
</rule>

<rule id="attach_a_record" refs={[system.provider, durable_sessions]}>
<must>make a record a session whose origin is `external` and whose history is read from the record, marking those items with the source `transcript`, and answer the same session when the same record is attached again</must>
</rule>

<rule id="follow_while_unowned" refs={[system.provider, durable_sessions]}>
<while>no CLI of the service runs an attached session and its provider has the `follow` feature</while>
<must>follow the record as it grows and report what it gains as the session's items and turns</must>
<then>a CLI running in a terminal of the host shows up as it works</then>
</rule>

<rule id="prompt_takes_over" refs={[system.provider, durable_sessions]}>
<must>stop following an attached session when a prompt comes for it, and resume it in a CLI of the service</must>
</rule>
