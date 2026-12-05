# Signing in {#sign_in}

Zitadel is the default identity provider, and any OIDC provider works. The install sets the
default up; with another provider only that setup step is left out.

| Who                       | Principal          | Authenticated by                                                    |
| ------------------------- | ------------------ | ------------------------------------------------------------------- |
| A person or service account | `user:<sub>`     | An OIDC access token at the hub                                     |
| Rookery                   | `node:rookery`     | A link credential made at install                                   |
| A host                    | `node:host.<id>`   | A link credential made at enrolment, with the hub's URL and pin     |
| The agent on a host       | none at the hub    | Its account's credentials on the host daemon's local socket         |
| A plugin's server code    | `node:rookery`, with the user's context | Its declared permissions and a token per call  |

<rule id="provider_setup" refs="system.command_line">
<must>set the default provider up through its APIs, its organisation, first administrator, a project with roles, the public clients for the command line and the console, and a client for the hub, so that running the install again changes nothing</must>
</rule>

<rule id="groups_claim" refs="system.hub">
<must>read a person's groups from the provider's roles of Rookery's project only</must>
</rule>

<rule id="device_sign_in" refs="system.command_line">
<must>sign in with PKCE in a browser, or with the device grant when asked</must>
</rule>

<rule id="no_minted_tokens" refs="system.server">
<must_not>mint tokens for people</must_not>
<then>service accounts and personal access tokens come from the provider</then>
</rule>

<rule id="directory" refs="system.server">
<must>offer administrators the provider's accounts through `rookery.accounts`: list, invite with a one-time link, deactivate, reactivate, remove and start a password reset</must>
<while>the provider is one Rookery can manage</while>
</rule>

<rule id="profile_from_provider" refs="system.server">
<must>read a person's name, login and email address from the provider's account the first time Rookery sees them and whenever an administrator lists the accounts</must>
<rationale>the hub passes on only a caller's principal and groups</rationale>
</rule>
