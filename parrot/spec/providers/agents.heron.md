# The agent CLIs {#agents}

Parrot has a provider for each of these CLIs, and for any agent that speaks the Agent Client
Protocol.

<rule id="claude_provider" refs={[system.provider, any_agent_cli]}>
<must>run Claude Code in its programmatic mode with stream-json in and out, partial messages and permission prompts on standard input and output, so that its text, thinking, commands, edits, web access, subagents, to-dos, plan approvals, questions and permission prompts become items and requests; offer the models the CLI lists, the efforts `low` to `max` and its permission modes; resume a session by its id; pass PNG, JPEG, GIF and WebP images, PDFs and text files as content blocks, refuse other files, and keep a prompt's text the last block, where the CLI reads a slash command from; read the transcripts under its projects folder to discover, attach and follow sessions; and need version 2.1 or later, signed in</must>
</rule>

<rule id="codex_provider" refs={[system.provider, any_agent_cli]}>
<must>run Codex through its app server, one server for each session, so that its messages, reasoning, commands, file changes, tool calls, searches, plans and approvals become items and requests; send a prompt during a turn as a steer; offer the models its server lists and the modes `default`, `read-only`, `untrusted`, `plan` and `full`, each with an approval policy, a sandbox and a collaboration mode; read its rollout files to discover, attach and follow threads; and need version 0.160 or later, signed in</must>
</rule>

<rule id="pi_provider" refs={[system.provider, any_agent_cli]}>
<must>run Pi in its RPC mode, one Pi for each session, so that its text, thinking, commands, edits and extensions' questions become items and requests; send a prompt during a turn as a steer; change the model and thinking level live; read its session files to discover, attach and follow sessions; read whether a model provider is ready from `pi auth check` and never from Pi's auth file, and need version 1.5 or later with a model provider signed in</must>
</rule>

<rule id="opencode_provider" refs={[system.provider, any_agent_cli]}>
<must>run opencode's server on a loopback port with a random password only the service knows, one server for each session, so that its text, reasoning, commands, edits, searches, to-dos, child sessions and permission requests become items and requests; change the model and mode live, and take the effort as the model's variant; report `signedOut` when it stores no credential; sign in through the service only with an API key; list and read the sessions it keeps through a short-lived server; and need version 1.19 or later</must>
<then>an attached opencode session shows what it held when it was attached, and a prompt resumes it</then>
</rule>

<rule id="acp_provider" refs={[system.provider, any_agent_cli]}>
<must>offer any agent that speaks the Agent Client Protocol as a provider of its own that an operator names with an id and a command, one agent process for each session, taking its models, reasoning levels and modes from what the agent reports, answering its permission requests with the agent's own options, queueing a prompt sent during a turn because the protocol can't add to a running turn, and never offering a file system or a terminal to the agent</must>
<then>such a provider can't discover or attach sessions, since these agents keep no record Parrot can read</then>
</rule>
