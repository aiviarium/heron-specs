# Agent sessions and transcripts {#sessions}

Parrot runs coding agents on each machine and exposes them through facets implementing
`parrot.agents`. Crow discovers every machine's facet automatically and draws their
sessions and live conversations.

<rule id="mount_across_agent_facets" refs={[system.agents_ui, agents.agent_sessions]}>
<must>mount once under the `parrot.agents` namespace while any machine advertises a `parrot.agents` facet, discovering machines on the hub and refreshing when hub facets change</must>
</rule>

<rule id="global_and_project_agent_lists" refs={[system.agents_ui, navigation.one_nav_tree]}>
<must>register an inline root Agents collection listing sessions across all machines (with a badge counting sessions waiting for a person's answer), a project-scoped Agents collection (`browse` [purpose](#navigation.nodes.purpose)) filtering sessions by their `project` label, and a full-bleed Chat page per session showing its machine, workspace path and branch or worktree in the page head</must>
</rule>

<rule id="start_session_dialog" refs={[system.agents_ui, agents.agent_sessions]}>
<must>provide a New session dialog (opening at most once even when a sessions list renders in multiple panes) to pick machine, absolute folder path, ready agent provider, compatible model, effort, mode and an optional opening prompt, remembering last choices per device, defaulting to known project or machine folders, tagging project-started sessions with the project's label and opening the chat immediately</must>
</rule>

<rule id="session_directory_and_actions" refs={[system.agents_ui, quiet_ui]}>
<must>keep the sessions list live across machines via a reconnecting watch, mark only sessions that are active or waiting on a person (leaving idle sessions unmarked), and offer Rename, Stop and Remove in each session's menu</must>
</rule>

<rule id="live_transcript_and_follow" refs={[system.agents_ui, agents.agent_sessions]}>
<must>stream a session's turns, items and requests live (resuming from the last seen sequence number on reconnect), auto-following the bottom while the reader is near the end (pausing when scrolled up and resuming on returning to the bottom), and displaying agent errors when a stopped session failed</must>
</rule>

<rule id="transcript_rendering_and_safety" refs={[system.agents_ui, agents.agent_sessions]}>
<must>render user prompts, safe Markdown responses (permitting only web and mail links and never injecting raw HTML), collapsible tool steps that reveal output on press, changed files as diffs, and any unknown future item kind as a generic step</must>
</rule>
