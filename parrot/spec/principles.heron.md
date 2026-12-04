# Principles and terms {#principles}

Parrot is a service that runs coding agents. A client calls the service's facet on a Sparrow
hub and never speaks to an agent CLI. These are the words the rest of the spec uses.

<term id="service">
The Parrot program on one machine: the runtime, its store and its providers, serving one facet.
</term>

<term id="facet">
The service's [Sparrow facet](#sparrow.schema.facet), which implements the `parrot.agents`
interface and is found by the hash of that interface's document.
</term>

<term id="provider">
The part of the service that runs one kind of agent CLI: it says what the CLI offers, starts it
for a session and reports what it does.
</term>

<term id="session">
A conversation with one agent in one folder, with an id that stays the same.
</term>

<term id="turn">
One run of an agent, from a prompt until it stops.
</term>

<term id="item">
One thing in a conversation, such as a prompt, a reply, a tool call or a file change.
</term>

<term id="request">
Something the agent asks a person and waits for: an approval, questions, free text or a sign-in.
</term>

<term id="workspace">
The folder a session works in, with the version-control checkout, branch and commit it belongs to and
whether it is a linked worktree.
</term>

<term id="record">
The agent CLI's own record of a session, such as a transcript file, which the provider can read.
</term>

<rule id="clients_call_the_facet" refs={[system.service, one_contract]}>
<must>offer every capability through methods of its [facet](#principles.facet), so that a program with a Sparrow session to the hub can do what any other client does</must>
</rule>

<rule id="providers_declare_features" refs={[system.provider, one_contract]}>
<must>list on each provider only the features its CLI has, and refuse a call that needs a feature the provider lacks, so that a client offers what the list names and nothing else</must>
</rule>

<rule id="service_runs_where_code_is" refs={[system.service, agents_where_code_is]}>
<must>start each session's CLI on the machine the service runs on, in the session's folder, as the account the service runs as</must>
<then>the CLI uses that account's sign-in and settings, and its files are the files the person's tools see</then>
</rule>

<rule id="no_model_calls_rule" refs={[system.provider, one_contract]}>
<must_not>call a model or hold a model's credentials</must_not>
<instead>run the agent CLI, which holds its own sign-in or is handed a key at its start, and report whether it is signed in</instead>
</rule>
