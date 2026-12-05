# Status hooks {#status_hooks}

A CLI in a terminal of a Rookery host can tell the host what it is doing, through the hooks its own
settings document. Parrot adds those hooks to the CLIs it installs, and the host shows the result as
the terminal's [program status](#rookery.terminals.status.program_status).

<rule id="hooks_with_the_cli" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>add, while the `agents` feature's `statusHooks` setting is on, status hooks to the documented hook configuration of each chosen CLI that Parrot hooks, Claude Code's `settings.json` and Codex's `hooks.json` in the agent account's home, and remove them when the CLI or the setting is off</must>
</rule>

<rule id="hooks_own_entries_only" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>change only the entries Parrot wrote, known by their guard and script path, keep every other entry and key, leave a file that does not parse as it is and say so, and write atomically, keeping the file's mode and one backup</must>
<then>a person's own hooks stay as they are</then>
</rule>

<rule id="hooks_no_credentials" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must_not>read or write a CLI's credential files or token variables, or wrap, patch or replace the CLI</must_not>
<instead>use only its documented hook settings</instead>
</rule>

<rule id="hooks_quiet_elsewhere" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>do nothing outside a Rookery terminal, print an empty JSON object, never fail a hook, and give up a report after 1.5 seconds</must>
<then>the hooks never change what the CLI does</then>
</rule>

<rule id="hooks_report_events" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>report each event to the terminal's [status socket](#rookery.terminals.status.status_socket) with the state the table gives, without keeping state between events, and report nothing for an event not in the table, nor for a tool event of a child agent</must>

| CLI and event | State |
| --- | --- |
| Claude Code `SessionStart` | `idle` |
| Claude Code `UserPromptSubmit`, `ElicitationResult` | `working` |
| Claude Code `PreToolUse`, `PostToolUse`, `PostToolUseFailure` | `working`, and `blocked` on a question for the tool that asks one |
| Claude Code `PermissionRequest` | `blocked` on a permission, or on a question for the tool that asks one |
| Claude Code `Elicitation` | `blocked` on a question |
| Claude Code `Stop` | `done` |
| Claude Code `StopFailure` | `error` |
| Claude Code `SessionEnd` | clear |
| Codex `SessionStart`, `Interrupt` | `idle` |
| Codex `UserPromptSubmit`, `PreToolUse`, `PostToolUse` | `working` |
| Codex `PermissionRequest` | `blocked` on a permission |
| Codex `Stop` | `done` |
</rule>

<rule id="hooks_need_current_cli" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>skip a CLI older than the version whose hook events Parrot uses, say so in the apply, and add the hooks at the next apply that finds it current</must>
</rule>

<rule id="hooks_trust_left_to_the_person" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must_not>approve a CLI's review of new hooks for the person, such as Codex's `/hooks` review</must_not>
<instead>leave the review to the person, and let the CLI's own reports through its terminal show its status until they have approved</instead>
</rule>
