# Parrot documentation {#overview}

Parrot runs coding agents on the machine where the code and the agent CLIs are, and serves them on a Sparrow hub. A Parrot service publishes one facet implementing the `parrot.agents` interface for its machine. Any client of the hub can then list the agents and start sessions in a folder. It sends prompts and answers approvals, and follows each turn as it streams in.

Parrot has no user interface. Crow's Parrot integration draws one, and any program with a Sparrow client can call the interface.

It is for people building a client over coding agents, running the service on their machines, or adding a provider for another agent CLI.

| Page | What it covers |
| --- | --- |
| [Getting started](#learn.quick_start) | A local hub, the service on it, and a first session from TypeScript |
| [Concepts](#learn.concepts) | The service, providers, sessions, turns, items and requests |
| [Items and events](#learn.items) | What a session holds, and how a client follows it |
| [Providers](#learn.providers.overview) | What a provider does, and the fake one |
| [Claude Code](#learn.providers.claude_code) | The `claude` provider |
| [Codex](#learn.providers.codex) | The `codex` provider |
| [Pi](#learn.providers.pi) | The `pi` provider |
| [opencode](#learn.providers.opencode) | The `opencode` provider |
| [ACP agents](#learn.providers.acp) | Any agent that speaks the Agent Client Protocol |
| [On Rookery hosts](#learn.on_rookery) | The Rookery plugin that runs the service on a host |
| [From the prototype](#learn.from_the_prototype) | Where Parrot came from, and what changed on the way |
| [The interface](https://github.com/aiviarium/parrot/blob/main/docs/reference/interface.md) | Every method and type of `parrot.agents@1` |
| [The API package](#learn.reference.api) | `@aiviarium/parrot-api`, what clients depend on |
| [The service](#learn.reference.service) | The `parrot` command, its options and where it keeps sessions |
| [Protocol translators](#learn.reference.agents) | `@aiviarium/parrot-agents` |

## Where to start {#where_to_start}

- To try Parrot, follow [Getting started](#learn.quick_start).
- To write a client, read [Concepts](#learn.concepts), [Items and events](#learn.items) and [the API package](#learn.reference.api).
- To add an agent CLI, read [Providers](#learn.providers.overview).

## How it fits together {#how_it_fits_together}

| Project | Is |
| --- | --- |
| [Sparrow](https://github.com/aiviarium/sparrow) | The protocol and the hub. A Parrot service is a node of a Sparrow hub |
| [Rookery](https://aiviarium.helight.dev/rookery/) | Provisioning and management for machines. It installs the agent CLIs and runs services on its hosts |
| [Crow](https://github.com/aiviarium/crow) | The app on Sparrow. Its Parrot integration is a client of the interface |
| Parrot | Coding agents on a machine, as one Sparrow interface |
