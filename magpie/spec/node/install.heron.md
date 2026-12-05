# Installing and upgrading {#install}

`magpie server install` sets a server up on Ubuntu 24.04 or later, run as root. It joins a hub
that exists, or sets up a plain Sparrow hub of its own.

| Mode        | How                                | The hub                                                                 |
| ----------- | ---------------------------------- | ----------------------------------------------------------------------- |
| Join        | `--hub LINK`, the default          | Someone else's. Its administrator defines the slice `magpie`, or hands the install a credential that may |
| Its own hub | `--own-hub`                        | A Sparrow hub from Sparrow's newest compatible release, which the install sets up and defines the slice in |

<term id="managed_database" aliases={["managed database"]}>
The Postgres the install runs in a container of its own for Magpie, unless the operator names a
database of their own.
</term>

<rule id="repeatable" refs="system.command_line">
<must>give every step of the install a deadline and a message, and change nothing that's already set up when it runs again</must>
</rule>

<rule id="checked_downloads" refs="system.command_line">
<must>check every file it downloads, Magpie's own release, Sparrow's and Bun's, against the checksums their releases publish, and refuse one that doesn't match</must>
</rule>

<rule id="slice_at_install" refs="system.command_line">
<when>the hub has no slice `magpie` the controller key may manage</when>
<must>define the slice and the key's grant with a hub administrator's credential when the operator gives one, and otherwise stop with the JSON the hub's administrator adds, then run again</must>
</rule>

<rule id="sign_in_default" refs="system.command_line">
<must>turn on Magpie's [own sign-in](#node.accounts) by default with its own hub and off when joining one, let the operator choose either way or name another issuer instead, and with its own hub list Magpie's issuer among the hub's trusted issuers</must>
</rule>

<rule id="sign_in_on_joined_hub" refs="system.command_line">
<when>Magpie joins a hub with its own sign-in on</when>
<must>print the issuer entry the hub's administrator adds, since a hub reads its issuers when it starts</must>
</rule>

<rule id="live_documents_optional" refs="system.server">
<while>the runtime the replica needs is missing or the replica has stopped</while>
<must>serve records and lists as usual, answer the live methods of `magpie.documents` with `unavailable` saying why, restart the replica with a backoff of up to a minute, and warn in the server's status</must>
</rule>

<rule id="schema_newer_refused" refs="system.server">
<must>refuse to start on a database whose schema is newer than the program knows, saying both versions</must>
</rule>

<rule id="upgrade" refs="system.server">
<must>upgrade when `magpie.server` is asked to, from a client or the command line: fetch the release, check it, keep a dump of the [managed database](#node.install.managed_database) and the previous program, switch, and restore both when the new program doesn't report healthy</must>
<then>an operator upgrades without a shell on the server</then>
</rule>

<rule id="external_database_warned" refs="system.command_line">
<when>the database isn't the managed one</when>
<must>warn before an upgrade that a rollback can't restore the database</must>
</rule>

<rule id="no_server_shell" refs="system.command_line">
<must_not>need SSH, copying files or replacing them on the server for an upgrade or a rollback</must_not>
</rule>
