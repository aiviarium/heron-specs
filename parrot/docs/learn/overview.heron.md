# Overview {#overview}

Parrot is a service that runs coding agents, such as Claude Code, Codex, Pi and opencode, where
the code is, and offers them to clients through one interface on a Sparrow hub. A client starts
a session, sends a prompt and watches items arrive, and answers the agent's requests, the same
way whichever agent does the work.

| Piece         | What it does                                                                                           |
| ------------- | ------------------------------------------------------------------------------------------------------ |
| The service   | Publishes one facet for a machine and keeps its sessions in a store that outlives restarts              |
| The runtime   | Owns ids, the queue of prompts, turns, requests and the sequence numbers a client catches up from       |
| A provider    | Translates one agent CLI into sessions, items and requests, and says what that CLI can do              |
| The plugin    | Installs the service on a Rookery host and has Rookery keep it running there                           |
| A terminal    | Lets an agent that has only a screen be a session, through a Rookery host's terminals                  |

Parrot has no screen of its own and makes no calls to a model. Clients, such as Crow's agents, draw
the conversation, and the agent CLIs talk to their models.

The [specification](#parrot.principles) states what each piece does.
