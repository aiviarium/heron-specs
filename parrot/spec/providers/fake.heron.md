# The fake provider {#fake}

<term id="fake_provider" aliases={["fake provider"]}>
A provider with no CLI and no model: a scripted agent for trying a client and for tests.
</term>

<rule id="fake_scripted" refs={[system.provider, any_agent_cli]}>
<must>offer a [fake provider](#providers.fake.fake_provider), always ready and with every feature, when an operator asks for it, that acts out the directives in double brackets in a prompt, such as text, thinking, a tool call, a command, an edit, a plan, an approval, a question, a hold, usage, a failure and an exit, and answers `You said:` with the prompt when it has none</must>
</rule>

<rule id="fake_alone_or_beside" refs={[system.service, any_agent_cli]}>
<must>let an operator run the fake provider beside the other providers or on its own</must>
<then>a client can be tried without any agent CLI installed</then>
</rule>

<rule id="fake_yields_not_waits" refs={[system.provider, any_agent_cli]}>
<must>go step by step, yielding between steps without waiting on a timer</must>
<then>streaming, steering and interrupts interleave as they would with a real CLI, and a test never waits for a fixed time</then>
</rule>

<rule id="fake_transcripts" refs={[system.provider, any_agent_cli]}>
<must>when given a folder of fake transcripts, one file of JSON lines for each session, discover, attach and follow them as sessions started elsewhere</must>
</rule>
