# Its own sign-in {#accounts}

Magpie can run the issuer its people sign in through: an OpenID Connect provider of its own,
with passkeys, passwords as a fallback and invite links. The hub trusts it as it trusts any
issuer. It is on by default when Magpie installs its own hub, and off when Magpie joins one.
Its administration is the interface `magpie.accounts`.

<term id="issuer">
Magpie's own OpenID Connect provider, at an HTTPS URL of its own, which the hub lists among
its trusted issuers.
</term>

<term id="account">
A person who signs in through the [issuer](#node.accounts.issuer): a name, an optional e-mail
address, the role `admin` or `member`, and whether they are active. An account is the
person's [record](#people.people) too.
</term>

<term id="credential">
What an [account](#node.accounts.account) signs in with: a passkey, or a password while the
server allows passwords.
</term>

<term id="invite">
A link that lets one person make an account, or a new credential for theirs, once, before it
expires.
</term>

## The issuer {#issuer_rules}

<rule id="standard_issuer" refs="system.issuer">
<must>be a standard OpenID Connect provider: discovery, `authorize`, `token`, `jwks`, `userinfo`, `revoke`, `end_session` and device authorization, with nothing the hub has to know about beyond an issuer entry</must>
<rationale>the hub checks Magpie's tokens as it checks any issuer's</rationale>
</rule>

<rule id="one_client" refs="system.issuer">
<must>know one client, `magpie-client`: a native public client with no secret, PKCE required, any loopback redirect `http://127.0.0.1:<port>/callback` and the redirects the operator lists, and the grants `authorization_code`, `refresh_token` and device code</must>
</rule>

<rule id="principals_and_groups" refs="system.issuer">
<must>name a person by their account's id, so the hub calls them `user:<account id>@<issuer id>`, and put `admin` and `member`, or `member` alone, in the groups claim</must>
<then>the hub's groups `group:admin@<issuer id>` and `group:member@<issuer id>` are the ones Magpie's slice grants by default</then>
</rule>

<rule id="signing_keys" refs="system.issuer">
<must>sign tokens with ES256, keep the keys sealed in the store, rotate them every 90 days, and keep the previous key in the JWKS until every token it signed has expired</must>
</rule>

<rule id="token_lifetimes" refs="system.issuer">
<must>issue access and ID tokens that last 15 minutes, and refresh tokens that last 30 days from their last use and are replaced at every use</must>
</rule>

<rule id="refresh_reuse" refs="system.issuer">
<when>a refresh token that was already replaced is used again</when>
<must>revoke every refresh token descended from the same sign-in</must>
</rule>

<rule id="browser_session" refs="system.issuer">
<must>end a browser session at the issuer after 12 hours idle or 7 days, at `end_session`, and when the account is deactivated or its sign-in reset</must>
</rule>

<rule id="tls" refs="system.issuer">
<must>serve over TLS: with the operator's certificate when given, and otherwise with a self-signed certificate of its own that it renews before it expires and that the install hands the hub as the issuer's `caFile`</must>
</rule>

## Accounts and credentials {#credentials}

<rule id="passkeys" refs="system.issuer">
<must>accept discoverable passkeys with user verification required and no attestation, bound to the issuer's host and origin, and log a sign count that goes backwards instead of refusing it</must>
<rationale>synced passkeys report a count of 0</rationale>
</rule>

<rule id="passwords" refs="system.issuer">
<while>the server allows passwords</while>
<must>accept a password of 12 to 256 characters that isn't the account's name or e-mail address, with no other composition rule, and keep only an argon2id hash of it in a form that records its parameters</must>
</rule>

<rule id="last_credential" refs="system.issuer">
<must_not>remove an account's last credential</must_not>
</rule>

<rule id="invites" refs="system.issuer">
<must>make an invite a link that carries 32 random bytes, keep only their SHA-256, accept it once, and let it expire after 7 days unless the administrator chose another time</must>
</rule>

<rule id="account_from_invite" refs="system.issuer">
<must>create the account, inactive, when the invite is made, and activate it when the person redeems the invite with a name and a credential</must>
</rule>

<rule id="reset" refs="system.issuer">
<must>reset an account's sign-in by ending its sessions and refresh tokens and handing out a link like an invite that lasts 24 hours, whose redemption adds a credential and removes the old ones</must>
</rule>

<rule id="first_admin" refs="system.command_line">
<when>Magpie installs its own hub with its own sign-in</when>
<must>make an invite for the first administrator, print it, and keep it in a file only root and Magpie's account may read; and make another one on request on the server itself</must>
</rule>

## Administration {#administration}

<rule id="accounts_interface" refs="system.server">
<while>its own sign-in is on</while>
<must>serve `magpie.accounts` to administrators: list and look up accounts, invite, reset a sign-in, change a role, deactivate, unlock and remove; and to every person, their own credentials, removing one, and a link to add one</must>
</rule>

<rule id="last_admin" refs="system.server">
<must>refuse with `failed_precondition` a change that would leave no active administrator: demoting, deactivating or removing the last one</must>
</rule>

<rule id="remove_keeps_record" refs="system.server">
<must>remove an account by deleting its credentials and sessions and disabling its record, which stays so history keeps its name</must>
</rule>

<rule id="credential_on_issuer" refs="system.server">
<must>add a passkey only on the issuer's own origin, through a single-use link that lasts 10 minutes</must>
<rationale>a passkey is bound to the origin it was made on</rationale>
</rule>

## Hardening {#hardening}

<rule id="rate_limits" refs="system.issuer">
<must>limit requests per client address: 10 a minute for sign-in and password attempts and for redeeming invites and resets, and 60 a minute at `token`, answering 429 with `Retry-After`; and slow device-code polling as RFC 8628 says</must>
</rule>

<rule id="forwarded_addresses" refs="system.issuer">
<must>take a client's address from `X-Forwarded-For` only when the request comes from a proxy the operator trusts</must>
</rule>

<rule id="lockout" refs="system.issuer">
<must>pause an account's password sign-in for 15 minutes after five failures in a row, double the pause at each further failure up to 24 hours, and clear it at a success, an unlock or a reset</must>
</rule>

<rule id="passkeys_never_locked" refs="system.issuer">
<must_not>pause sign-in with a passkey</must_not>
<rationale>a passkey can't be guessed, and pausing it would let anyone lock a person out</rationale>
</rule>

<rule id="same_answer" refs="system.issuer">
<must>answer an unknown name, a wrong password and a paused account in the same words and the same time</must>
</rule>

<rule id="csrf" refs="system.issuer">
<must>accept a change only as a POST from the issuer's own origin, by `Sec-Fetch-Site` or `Origin`, carrying a token that matches its cookie; and accept a WebAuthn challenge only once, from the session it was made for</must>
</rule>

<rule id="cookies" refs="system.issuer">
<must>keep sessions in `__Host-` cookies that are `Secure` and `HttpOnly`, with session ids of 32 random bytes stored only as their SHA-256 and replaced at sign-in</must>
</rule>

<rule id="headers" refs="system.issuer">
<must>send a content security policy that allows only the issuer's own scripts, styles, images and forms and no framing, with `nosniff`, no referrer and no caching</must>
</rule>

<rule id="audit" refs="system.server">
<must>record in the audit sign-ins that succeed and fail, without the name tried, pauses, invites, resets, changes of role and of activity, and credentials added and removed</must>
</rule>

<rule id="store_down" refs="system.issuer">
<while>the store can't be reached</while>
<must>answer the sign-in pages with 503, while tokens already issued keep working until they expire</must>
</rule>
