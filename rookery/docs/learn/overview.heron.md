# Overview {#overview}

Rookery manages the machines that people and coding agents develop on. One server holds
the records and runs the platform; every machine it manages, a host, runs a daemon that
links to the same hub.

| Piece            | What it does                                                                                  |
| ---------------- | --------------------------------------------------------------------------------------------- |
| The hub          | A Sparrow hub that every client, host and service reaches Rookery through                     |
| The server       | Keeps the records, runs jobs and the platform's services, and writes the hub's configuration  |
| A host           | Any Linux machine with Rookery's daemon: terminals, files, applies, features and provisioners |
| The mesh         | An encrypted overlay between every machine, with the server as its certificate authority      |
| A client         | The `rookery` command, Crow's console, an agent or any other Sparrow client                   |

A host is what its profile says: a list of features from plugins, applied on the host, each
bringing its settings, actions and the machines it can make. People work in teams and
projects, which share access and settings, and the platform gives every feature and plugin
the same data, documents, jobs, notifications and settings.

The [specification](#rookery.topology) states what each piece does.
