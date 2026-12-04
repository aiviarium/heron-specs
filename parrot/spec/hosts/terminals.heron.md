# Agents in terminals {#terminals}

Some agent CLIs have no protocol to speak, only a screen. Parrot runs one in a terminal of the
host and reads the screen through [Rookery](#rookery.terminals.trees.profile).

<rule id="terminal_needs_host_and_profile" refs={[system.provider, runs_on_rookery_hosts]}>
<must>offer a terminal provider only to a service a host started, refuse the option on a node of its own, and mark the provider `missing` while the host has no terminal profile that recognises the program</must>
</rule>

<rule id="terminal_runs_in_folder" refs={[system.provider, runs_on_rookery_hosts]}>
<must>start the program in the session's folder as the agent account, and label the terminal `parrot.session=<the session's id>`</must>
<then>a client that lists the host's terminals finds the one of a session</then>
</rule>

<rule id="terminal_prompt" refs={[system.provider, runs_on_rookery_hosts]}>
<must>send a prompt with the profile's `submit` action, and one of several lines with its `submit-paste` action</must>
</rule>

<rule id="terminal_prompt_shown" refs={[system.provider, runs_on_rookery_hosts]}>
<must>send the first prompt only once the host's profile reads the agent's prompt, which the profile's `idle` state shows, and fail the prompt saying what the profile reads when it doesn't show within a minute</must>
<then>a host's agent state, which says idle as soon as the program's output stops, doesn't send a prompt to a screen the profile doesn't recognise yet</then>
</rule>

<rule id="terminal_state" refs={[system.provider, runs_on_rookery_hosts]}>
<must>take the session's state from the host's agent state for the terminal, so that `working` is a running turn, and end the turn after the agent has been idle for a moment</must>
<then>a profile's `idle` between two steps of the agent's work doesn't end a turn early</then>
</rule>

<rule id="terminal_dialogs" refs={[system.provider, runs_on_rookery_hosts]}>
<must>show a terminal blocked on a permission as an approval and one blocked on a question as a question with the dialog's options, answer them with the profile's `approve`, `deny` and `choose` actions, and withdraw the request when the dialog is answered in the terminal</must>
</rule>

<rule id="terminal_interrupt_end" refs={[system.provider, runs_on_rookery_hosts]}>
<must>interrupt with the program's stop key and end the turn as interrupted, close the terminal when the session stops, and end the session with the program's exit code when it exits</must>
</rule>

<rule id="terminal_conversation_stays" refs={[system.provider, runs_on_rookery_hosts]}>
<must>leave the conversation in the terminal, show when the agent works, what it asks and when it stops, say in a notice where the rest is, and count a turn a person types in the terminal as a turn of the session</must>
</rule>
