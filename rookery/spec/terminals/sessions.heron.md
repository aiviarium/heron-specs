# Sessions {#sessions}

<term id="session">
A terminal or a process the host daemon runs on a host, as the [agent account](#hosts.hosts.agent_account) or, with
`manage`, as another account, with its output kept for reading and attaching.
</term>

<term id="attach">
Joining a [session](#terminals.sessions.session): its output as a live byte stream, first
a paint of the current screen, then everything it writes, and the caller's input and
control frames, resize, focus and the emulator's replies, in the other direction.
</term>

<term id="observer">
An attached caller that reads a session's output and sends nothing.
</term>

<rule id="host_emulates" refs="system.host_daemon">
<must>keep each terminal's screen in a terminal emulator of its own on the host, supporting the alternate screen, mouse reporting, bracketed paste, truecolor, the kitty keyboard protocol, OSC 8 links, OSC 52 clipboard, title and working directory, and Unicode widths</must>
</rule>

<rule id="first_paint" refs="system.host_daemon">
<when>a caller attaches</when>
<must>send first a paint that reproduces the terminal's current screen, modes and cursor exactly, then its output unchanged as it comes</must>
<then>a full-screen TUI shows correctly to a caller who attaches in the middle of it</then>
</rule>

<rule id="many_viewers" refs="system.host_daemon">
<must>let several callers attach to one session at once, each with its own flow control, so a slow viewer neither loses output nor slows the others, and give a viewer that falls too far behind a fresh paint</must>
</rule>

<rule id="attach_or_observe" refs="system.host_daemon">
<must>require the grant to write to a session for attaching with input, and a separate grant for observing</must>
</rule>

<rule id="size_owner" refs="system.host_daemon">
<must>size a terminal by the attached callers that send resizes, and tell every viewer its size</must>
</rule>

<rule id="replies_tagged" refs="system.host_daemon">
<must>pass the emulator replies a viewer sends, such as answers to terminal queries, apart from typed input, so that only one reply reaches the program</must>
</rule>

<rule id="sessions_survive" refs="system.host_daemon">
<must>keep every session, its program, its screen and its output, running through a restart or an update of the host daemon, and serve it again when the daemon is back</must>
<then>agents run for hours across updates of Rookery</then>
</rule>

<rule id="output_kept" refs="system.host_daemon">
<must>keep a bounded scrollback of each session's output that callers can read by bytes or by its last lines, and its screen as text</must>
</rule>

<rule id="write_without_attach" refs="system.host_daemon">
<must>let a caller type into a terminal, resize it, signal its process group and close it without attaching</must>
</rule>

<rule id="close_session" refs="system.host_daemon">
<when>a session is closed</when>
<must>hang it up, kill it after 5 seconds if it is still running, and forget it with its output</must>
</rule>

<rule id="session_events" refs="system.host_daemon">
<must>stream the sessions a caller may use and every change to them, start, title, size and exit, until the caller ends the call</must>
</rule>
