# Items {#items}

An [item](#principles.item) has an id, its turn, its parent, its source and a body. The body
says what it is.

<rule id="item_kinds" refs={[system.runtime, one_contract]}>
<must>give each item one of these bodies: `user` for a prompt, `assistant` for the agent's text as Markdown, `reasoning` for its thinking or a summary of it, `tool` for a tool call, `command` for a shell command with its folder, output and exit code, `fileChange` for changed files with unified diffs, `plan` for steps or prose that is a draft or proposed for approval, `subagent` for an agent the agent started, `web` for a search or a page fetch, `compaction` for a summarised conversation, `notice` for a line from the CLI or the service, and `error`</must>
</rule>

<rule id="item_source" refs={[system.runtime, one_contract]}>
<must>mark each item with where its content came from, `native` for the CLI's own protocol, `transcript` for its record and `runtime` for the service, and not with which CLI made it</must>
<then>the value `terminal`, once for a CLI's screen, is unused: no provider sets it</then>
</rule>

<rule id="streaming_items" refs={[system.runtime, one_contract]}>
<must>mark an item `streaming` while its text still arrives, and put the items a subagent's steps make under it by their parent</must>
</rule>

<rule id="output_bounded" refs={[system.runtime, one_contract]}>
<must>cut the output of a tool or a command at 64 KiB</must>
</rule>

<rule id="item_ids_stable" refs={[system.provider, sessions.durable_sessions]}>
<must>give an item the same id each time the CLI or its record reports the same thing, and give a turn the same id each time a record is read</must>
<then>a session that is read again, or followed, doesn't repeat itself</then>
</rule>

<rule id="runtime_drops_stale_reports" refs={[system.runtime, one_contract]}>
<must>drop what a provider reports after the run it belongs to is over</must>
<then>a provider doesn't check whether its run is still current</then>
</rule>
