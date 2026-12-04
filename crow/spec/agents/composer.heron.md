# Composer, steering, queueing and requests {#composer}

A session's chat composer configures the running agent, sends or steers prompts while work
is in flight, manages queued messages and displays approvals and questions inline.

<rule id="composer_input_and_chips" refs={[system.kit, phones_first]}>
<must>send on Enter, insert a newline on Shift+Enter, strip pasted rich markup to plain text, treat inline command or mention chips as atomic tokens (keeping the caret outside chips and removing a whole chip on one Backspace), and anchor trigger menus as popovers on desktop and full-width sheets above the composer on phones</must>
</rule>

<rule id="agent_commands_menu" refs={[system.agents_ui, agents.agent_sessions]}>
<must>populate the composer's `/` trigger menu from the active agent provider's declared commands and skills so a prompt starting with `/name` invokes the chosen command or skill</must>
</rule>

<rule id="session_configuration_choices" refs={[system.agents_ui, agents.agent_sessions]}>
<must>offer model, effort (filtered to what the chosen model supports) and mode selectors in the composer whenever the provider has multiple choices, applying changes through session configuration and showing an informational toast if the provider applies a non-live change only when the agent restarts</must>
</rule>

<rule id="steer_queue_and_interrupt" refs={[system.agents_ui, agents.agent_sessions]}>
<while>an agent turn is running</while>
<must>offer a Stop control to interrupt the turn and a delivery selector listing the provider's supported modes (Steer first when supported, Queue, and Interrupt when supported), and leave the choice to the service until provider capabilities load</must>
</rule>

<rule id="queue_management_and_pause" refs={[system.agents_ui, agents.agent_sessions]}>
<must>mark queued user prompts with a Queued indicator and a Take out of the queue action, and display a composer notice whenever interrupting a turn pauses pending queued messages</must>
</rule>

<rule id="answering_agent_requests" refs={[system.agents_ui, agents.agent_sessions]}>
<must>present open agent requests at the end of the transcript in oldest-first order: approvals as an approval card showing the affected command, paths or host with Allow once, Allow for longer, Deny and any extra provider choices; questions as a form supporting single-select, multi-select and free text; text input and sign-in prompts with codes and web-only links; and a free-text fallback for unknown request kinds</must>
</rule>
