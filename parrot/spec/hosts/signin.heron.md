# Signing in {#signin}

A host with a CLI but no sign-in has a provider whose status is `signedOut`. A person signs in from
a client, outside any session and without a terminal of the host, through the same facet as everything else.

<rule id="signin_through_facet" refs={[system.service, runs_on_rookery_hosts]}>
<must>offer, for a provider whose CLI can be driven, a call that signs in to it, as a stream of the steps a person has to do and the provider with its new status at the end, a call that gives a step the code a person pasted, and a call that signs out</must>
<then>a client shows a sign-in with no knowledge of any CLI</then>
</rule>

<rule id="signin_runs_the_cli_login" refs={[system.provider, agents_where_code_is]}>
<must>run the CLI's own login command as the account the service runs as and read from its output what a person has to do, a link to open, a code to enter there or a code to paste back</must>
<then>the CLI keeps its own credentials and the service never holds one</then>
</rule>

<rule id="signin_steps" refs={[system.provider, runs_on_rookery_hosts]}>
<must>give each step an id, the text to show, the link and the code where the CLI gave them, and whether it waits for a pasted code; send each once, when the CLI has shown what a person needs; and not send a step again because the CLI goes on after the code was given</must>
</rule>

<rule id="signin_codes_never_leak" refs={[system.provider, agents_where_code_is]}>
<must_not>put a pasted code, or anything the CLI's login reads, in a command line, a log or an error message</must_not>
<instead>write it to the login's standard input, or to its terminal when the CLI refuses to sign in without one, replace every code answered during a sign-in with `[code]` in what a failed sign-in says, and replace the value of any parameter or field that looks like a secret, such as `code`, `state`, `token`, `access_token` or `refresh_token`, with `[redacted]`, whether or not it was pasted; refuse an empty code as an invalid argument</instead>
</rule>

<rule id="signin_key_kept_until_account" refs={[system.provider, agents_where_code_is]}>
<must>remove an API key kept for a provider when a sign-in with an account has succeeded, and not before</must>
<then>a cancelled or failed sign-in leaves the provider as it was</then>
</rule>

<rule id="signin_no_plan_tokens" refs={[system.provider, agents_where_code_is]}>
<must_not>sign in through the service to a plan of a Claude or ChatGPT subscription with a CLI that is not the provider's own, or hand a CLI a subscription token that a person made for their own scripts, such as `CLAUDE_CODE_OAUTH_TOKEN`</must_not>
<instead>take an API key, or leave the plan sign-in to the person it belongs to, in the CLI's own interface</instead>
</rule>

<rule id="no_plan_through_harness" refs={[system.provider, agents_where_code_is]}>
<must_not>run a session on a plan of a subscription, such as a Claude or ChatGPT plan, that a CLI which is not the provider's own holds, however the plan was signed in to, and not even for a plan signed in to in the CLI's own interface</must_not>
<instead>report the provider as an error that says which plan it is signed in to and asks for an API key, check again when a session starts, refuse the session as a failed precondition, and let a sign-out remove the plan</instead>
</rule>

<rule id="signin_in_a_terminal_when_needed" refs={[system.provider, runs_on_rookery_hosts]}>
<must>run a login that refuses to start without a terminal in a terminal of the service's own, wide enough that no link is wrapped, and answer a menu whose first choice is the one to take</must>
</rule>

<rule id="signin_methods" refs={[system.provider, one_contract]}>
<must>list on a provider that signs in to several things, such as Pi to each of its model providers or opencode to each of its integrations, the ways to sign in, each with an id, a name and a line on what it needs, before any sign-in starts; require one of them when a sign-in starts, and refuse a missing or unknown one, or one for a provider that lists none, as a failed precondition</must>
<then>a client shows the choices first, and a provider with one way needs none</then>
</rule>

<rule id="signin_needs_manage" refs={[system.service, one_contract]}>
<must>let only a caller with manage on the host sign in, answer a step or sign out, and let a caller with use list the providers</must>
<then>a change of which account the host's CLI uses, for everyone on the host, is not a thing every user can do</then>
</rule>

<rule id="signin_status_after" refs={[system.provider, runs_on_rookery_hosts]}>
<must>check the provider again when a sign-in succeeds or fails and when a sign-out ends, and end a sign-in with the provider as it is then</must>
<then>the status a client shows is the one after the sign-in, not the one it cached</then>
</rule>

<rule id="signin_ends_cleanly" refs={[system.provider, runs_on_rookery_hosts]}>
<must>stop a sign-in's CLI and its process group when the client ends the call, when the same provider signs in again, when the service stops, and after 15 minutes without an answer, and end a failed sign-in with a failed precondition that carries the last of what the CLI said</must>
</rule>

<rule id="signin_sign_out" refs={[system.provider, runs_on_rookery_hosts]}>
<must>sign out of everything the provider signs in to through the service, with the CLI's own logout, learning what to sign out of from the CLI's own status command or the names it lists, and never by reading the file where it keeps credentials</must>
</rule>

<rule id="signin_undrivable_says_so" refs={[system.provider, runs_on_rookery_hosts]}>
<must>answer a sign-in to a provider whose CLI the service can't drive as a failed precondition, and say in the provider's detail when it is `signedOut` which command to run as the account the service runs as</must>
<then>a CLI that can't be driven fails in words, never silently</then>
</rule>

<rule id="signin_fake" refs={[system.provider, runs_on_rookery_hosts]}>
<must>give the [fake provider](#providers.fake.fake_provider) a scripted sign-in, started with an option, that shows a link and a code to enter and then asks for a code to paste back, and fails any other code</must>
<then>a client's tests cover every step of a sign-in with no vendor</then>
</rule>
