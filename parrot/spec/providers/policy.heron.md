# Provider policy {#policy}

Parrot drives agent CLIs on people's own provider accounts, so what a provider allows is a design
constraint on every feature, and a banned account is the worst thing Parrot can cause. This page says
what each provider allows, as last checked in December 2026, and the rules that keep Parrot inside
it. Adding a provider means adding its row here, and a change to a provider's terms means changing
its row and anything that depended on the old one.

Each cell is a summary of the linked sources, not a copy of them. A source that changed after the
month a row was last checked is read again before that row is relied on.

## Anthropic: Claude Code {#policy_claude}

| | |
| --- | --- |
| Sign-in | A Claude account (Free, Pro, Max, Ultra, Team, Enterprise) or an API key, through Anthropic's own flow. Third parties may not offer Claude.ai login in their own applications. |
| Credentials | Subscription OAuth tokens are for Claude Code and Claude.ai only, and not for any other product, tool or service, the Agent SDK among them. Developers may not collect, store or intermediate Claude.ai credentials or session tokens. Integrations use API keys from the Console or a supported cloud. |
| Automation | Advertised plan limits assume ordinary, individual use. Products, services and automation use API keys. Configuring one's own API key for one's own authorised users is allowed when the key's owner is billed. |
| Concurrency and limits | Plan limits are for one person's ordinary use. Anthropic enforces its terms on the server and may do so without notice. |
| What Parrot offers | The `claude` CLI as published, signed in by its own `claude auth login` for the one person it belongs to, or with an API key. |
| Sources | [Claude Code legal and compliance](https://code.claude.com/docs/en/legal-and-compliance); coverage by [GIGAZINE](https://gigazine.net/gsc_news/en/20260220-anthropic-third-party-block/) and [WinBuzzer](https://winbuzzer.com/2026/02/19/anthropic-bans-claude-subscription-oauth-in-third-party-apps-xcxwbn/) |
| Last checked | 2026-12 |

## OpenAI: Codex {#policy_codex}

| | |
| --- | --- |
| Sign-in | Sign in with ChatGPT or an API key. An app that uses ChatGPT sign-in uses OpenAI's supported flow, never asks for a password or a session cookie, and doesn't impersonate OpenAI or another project. |
| Credentials | A plan's tokens may not be pooled, transferred, shared or used for another person's requests, and requests must come from a runtime only the plan's owner controls. Tokens are kept locally, under the user's control. API keys are billed to the OpenAI Platform account. |
| Automation | API keys are the recommended credential for programmatic work such as CI. Background use of a plan needs the user's express consent, and only for that user's own activity. Enterprise automation has access tokens of its own. |
| Concurrency and limits | Plan limits are shared by every app that uses the plan. Creating accounts, splitting usage, rotating accounts or otherwise bypassing limits is not allowed. The App Server protocol was not designed as a stable API. |
| What Parrot offers | The `codex` CLI, signed in by its own `codex login` for the one person it belongs to, or with an API key. Parrot follows the App Server protocol as it is and detects its version. |
| Sources | [Codex authentication](https://developers.openai.com/codex/auth); [Sign in with ChatGPT terms](https://openai.com/policies/sign-in-with-chatgpt-terms/); [Using Codex with your ChatGPT plan](https://help.openai.com/en/articles/11369540); [Unlocking the Codex harness](https://openai.com/index/unlocking-the-codex-harness/) |
| Last checked | 2026-12 |

## Pi {#policy_pi}

| | |
| --- | --- |
| Sign-in | Pi's own `/login`, with an account or an API key, for each model provider it supports. Pi is a third-party harness, so the terms of the provider whose plan it signs in to apply. |
| Credentials | Pi keeps tokens and keys in `~/.pi/agent/auth.json`, in plain text. Its subscriptions page lists plans that sign in with an account, such as a ChatGPT plan through the `openai-codex` provider, and plans that take a plan's own API key. It lists no Claude plan. |
| Automation | The plan provider's terms. None found that allow a plan to run unattended work in Pi. |
| Concurrency and limits | The plan's, and the model provider's. |
| What Parrot offers | API keys. No account sign-in for ChatGPT or Claude plans until their providers are shown to allow Pi. |
| Sources | [Pi providers](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/providers.md); [Pi subscriptions](https://github.com/badlogic/pi-mono/blob/main/packages/coding-agent/docs/subscriptions.md) |
| Last checked | 2026-12 |

## opencode {#policy_opencode}

| | |
| --- | --- |
| Sign-in | opencode's own `/connect`, with an account, such as ChatGPT or GitHub Copilot, or with an API key, for each integration. It is a third-party harness, so the terms of the provider whose plan it signs in to apply. |
| Credentials | opencode keeps credentials in its own store, which `opencode auth list` names without their contents. Its provider docs list a ChatGPT Plus or Pro sign-in and a GitHub Copilot device sign-in beside API keys. |
| Automation | The plan provider's terms. None found that allow a plan to run unattended work in opencode. |
| Concurrency and limits | The plan's, and the model provider's. |
| What Parrot offers | API keys. No account sign-in for ChatGPT or Copilot plans until their providers are shown to allow opencode. |
| Sources | [opencode providers](https://opencode.ai/docs/providers/) |
| Last checked | 2026-12 |

Where a provider's terms are unclear for a tool, Parrot takes the side that can't cost anyone an
account, and the question stays open until the provider says.

## Rules {#policy_rules}

<rule id="policy_table_kept" refs={[system.provider, any_agent_cli]}>
<must>keep a row in the table above for every provider, with the sources it was taken from and the month it was last checked, and have adding a provider, or a change to what a provider's terms allow, change that row in the same review</must>
<then>no provider is added without anyone reading what it allows</then>
</rule>

<rule id="official_clients_only" refs={[system.provider, agents_where_code_is]}>
<must>run each provider's own CLI as the provider publishes it, and never extract, copy, proxy or reuse a CLI's subscription tokens outside that CLI, never offer a sign-in of its own to a provider's account, and use only API keys wherever the service itself would call a provider</must>
<then>the provider sees the client it knows, with the credentials it issued for that client</then>
</rule>

<rule id="cli_owns_sign_in" refs={[system.provider, agents_where_code_is]}>
<must>leave each CLI's sign-in to the CLI, run with its owner present at a client, never ask for a password or a session cookie, and never read a CLI's credential files or the tokens in its environment, learning what it needs to know from the CLI's own status command</must>
<then>a credential stays where its CLI keeps it, and the service never holds one it could leak</then>
</rule>

<rule id="one_person_one_account" refs={[system.provider, agents_where_code_is]}>
<must>treat a CLI signed in to a subscription account as belonging to the one person who signed it in, record who that is, show it with the provider, let only that person start, prompt, resume or send queued prompts on it, refuse anyone else with `permission_denied` and a sentence that says to use an API key instead, and never replace one person's sign-in with another's without that person signing out first or a caller with manage saying to replace it</must>
<then>a subscription is never one person's plan used for another's requests, and a host that several people use runs on API keys</then>
</rule>

<rule id="api_keys_shared" refs={[system.provider, agents_where_code_is]}>
<must>let every caller with use run sessions on a CLI that is signed in with an API key, and bill nothing of it to anyone but the key's owner</must>
<then>a shared host's default is the credential the providers allow it to share</then>
</rule>

<rule id="no_limit_evasion" refs={[system.provider, any_agent_cli]}>
<must_not>switch accounts or credentials by itself when a limit is reached, spread work over several accounts, or retry a refused request in a storm</must_not>
<instead>show the limit, and leave switching to a person's own choice; keep the sessions that share one account to a number it can bear, queueing the rest; and back off between retries</instead>
</rule>

<rule id="automation_credentials" refs={[system.provider, any_agent_cli]}>
<must>run what no person is watching, such as schedules, webhooks and orchestrated sessions, on API keys or other usage-based credentials by default, and on a consumer subscription only when its owner chose that, explicitly and on the record, with the provider's terms shown and only where the table above says they allow it</must>
<then>an unattended run never burns a plan that its terms don't give to automation</then>
</rule>

<rule id="unattended_runs_on_keys" refs={[system.provider, any_agent_cli]}>
<must>let a caller mark a session as unattended when it starts, run it on an API key, and fail the start as a failed precondition when the CLI is signed in to a subscription and the caller didn't choose it; accept the choice only from the account's owner, only for a provider whose terms give a subscription to automation, and record who chose it on the session</must>
<then>an unattended session never runs on a subscription by accident, and the record says who made it</then>
</rule>

<rule id="unattended_stays_on_keys" refs={[system.provider, any_agent_cli]}>
<must_not>let an unattended session that began on an API key go on running on a subscription that was signed in to since</must_not>
<instead>pause its queue and refuse its next prompt as a failed precondition</instead>
</rule>

<rule id="turns_capped_per_account" refs={[system.provider, any_agent_cli]}>
<must>run at most a set number of turns at once on one provider's account, four unless the host says otherwise, queue the prompts that would start more in the order they asked, say on the session that it waits, and start each as a turn ends, without a session's own queue passing a session that asked earlier; fail the promotion of a queued prompt at the limit as resource exhausted and leave it queued</must>
<then>parallel sessions share an account's limits without storming it</then>
</rule>

<rule id="limit_changes_nothing" refs={[system.provider, any_agent_cli]}>
<must_not>sign in, sign out, switch accounts or credentials, or retry a turn by itself because a limit or an error was reported</must_not>
<instead>end the turn with the CLI's error, and leave the next step to a person</instead>
</rule>

<rule id="credential_reads_checked" refs={[system.provider, agents_where_code_is]}>
<must>fail a build of the service when code reads a provider's credential file, token variable or keychain entry, unless an entry of a list kept beside the check names the file and the reason, and fail it when an entry no longer matches anything</must>
<then>rule 2 of the policy is held by a check, and an exception is a reviewed line with its reason</then>
</rule>

<rule id="honest_identity" refs={[system.provider, any_agent_cli]}>
<must_not>fake a user agent, a client id or a header, or pass itself off as an official client</must_not>
<instead>start the CLI as it is, so that every request carries the CLI's own identity</instead>
</rule>

<rule id="protocol_changes_tolerated" refs={[system.provider, any_agent_cli]}>
<must>pin no version of a CLI, detect the version of the CLI and of the protocol it talks, such as Codex's App Server, and say in the provider's status, in a sentence, when they are outside what the provider covers</must>
<then>a CLI that updates itself degrades in words and not by misbehaving</then>
</rule>
