# Watching and history {#watching}

Every change to a session, its turns, its items or its requests gets the session's next
sequence number, and a watcher receives it as an event.

<rule id="watch_streams_events" refs={[system.runtime, durable_sessions]}>
<must>answer a watch of a session with the session, then its turns, items and requests, then `synced`, and then every change as it happens, each event carrying its sequence number and its time</must>
</rule>

<rule id="watch_from_a_number" refs={[system.runtime, durable_sessions]}>
<must>when a watch gives the sequence number it last saw, send only what changed after it, with an item whose text grew arriving whole, and when the number is one the session has never reached, send `reset` and then everything</must>
<then>a client that drops its connection catches up without reading the conversation again</then>
</rule>

<rule id="deltas_for_text" refs={[system.runtime, durable_sessions]}>
<must>send text that is still arriving as a delta added to the item's text, or to its output for a tool or a command, and send an item that is taken away as `removed`</must>
</rule>

<rule id="slow_watchers_end" refs={[system.runtime, durable_sessions]}>
<must>end a watcher that falls more than 10,000 events behind with `resource_exhausted`</must>
<then>it watches again from the last number it saw, and one slow client never holds up the others</then>
</rule>

<rule id="watch_the_list" refs={[system.runtime, durable_sessions]}>
<must>answer a watch of the list with the sessions that match a query, then `synced`, then each matching session when something worth showing changes, such as its state, its title or its queue, and report a session that stops matching or is removed as `removed`</must>
</rule>

<rule id="history_pages" refs={[system.runtime, durable_sessions]}>
<must>page a session's items with the newest page first and a cursor to the page before it, in the order the items started</must>
</rule>
