# What a provider says and does {#contract}

<rule id="provider_listing" refs={[system.provider, any_agent_cli]}>
<must>list each provider with its id, its name, its version where it found one, its status and, when it isn't `ready`, a detail that says why in a sentence a person can act on, and with its models, efforts, modes and commands and the defaults of the three settings</must>
</rule>

<rule id="provider_status" refs={[system.provider, any_agent_cli]}>
<must>give a provider the status `ready` when its CLI is installed and signed in, `missing` when it isn't installed or isn't on the service's path, `signedOut` when it is installed but not signed in, `unsupported` when its version is outside the range the provider covers and `error` when checking failed</must>
</rule>

<rule id="status_rechecked" refs={[system.provider, any_agent_cli]}>
<must>ask a CLI again after five minutes, and sooner, after 30 seconds, when it was missing or didn't answer</must>
<then>a CLI installed meanwhile shows up without restarting the service, and a slow check doesn't repeat on every call</then>
</rule>

<rule id="provider_features" refs={[system.provider, any_agent_cli]}>
<must>give a provider only the features its CLI has, from `steer`, `interrupt`, `resume`, `attach`, `follow`, `images`, `files`, `liveModel`, `liveEffort`, `liveMode` and `usage`</must>
</rule>

<rule id="provider_commands" refs={[system.provider, any_agent_cli]}>
<must>list the slash commands and skills the CLI offers, as far as it reports them before a session, each as a command or a skill</must>
</rule>

<rule id="provider_reports_not_owns" refs={[system.provider, any_agent_cli]}>
<must>leave to the runtime the ids, turns, queue, requests, sequence numbers, store and watchers, and have a provider start a CLI for a session, report what the CLI does as items, requests and turns, answer requests, interrupt, apply settings and end the CLI</must>
</rule>

<rule id="cli_own_process_group" refs={[system.provider, agents_where_code_is]}>
<must>run each CLI in the session's folder in a process group of its own, so that ending it ends what it started</must>
</rule>

<rule id="provider_tests_without_models" refs={[system.provider, any_agent_cli]}>
<must_not>need a real model to be tested</must_not>
<instead>test a provider against fake CLIs that speak the CLI's protocol</instead>
</rule>
