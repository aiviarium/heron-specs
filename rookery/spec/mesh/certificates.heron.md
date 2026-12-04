# Certificate authorities and certificates {#certificates}

The mesh is Nebula. Nebula has no intermediate certificate authorities, so every machine
trusts two roots, and each signs certificates for some groups only.

| Authority | Where its key is                                   | Signs the groups                          |
| --------- | -------------------------------------------------- | ----------------------------------------- |
| Online    | Sealed in the server's database                    | `host`, `nest`, `machine`, `user`         |
| Offline   | The operator's machine or a hardware key           | `hub`, `rookery`, `lighthouse`, `ops`     |

<rule id="groups_by_authority" refs="system.server">
<must>restrict each authority by group, not by network, and match firewall rules on both the group and the authority's name</must>
<then>a `hub` certificate from the online authority matches no rule, and a leaked online key gives host-level identities only</then>
</rule>

<rule id="single_authority" refs="system.command_line">
<when>the install is asked for a single authority</when>
<may>put both roots in one authority on the server, for a lab</may>
</rule>

<rule id="lifetimes" refs="system.server">
<must>issue host certificates for 7 days, people's certificates for 30 days, the online authority for a year and the control host's certificate, from the offline authority, for a year</must>
<rationale>short lifetimes are the mesh's revocation; the offline authority stays offline for a year at a time</rationale>
</rule>

<rule id="renewal" refs="system.host_daemon">
<must>check its certificate every minute, renew it at half its lifetime with a key pair it makes itself, and send only the public key</must>
</rule>

<rule id="renewal_fills_in" refs="system.server">
<when>a host asks to renew</when>
<must>fill in the certificate's address and groups from its own records, never from the request, and limit how often a host may renew</must>
</rule>

<rule id="revocation" refs="system.server">
<must>push a blocklist of revoked certificates to every host daemon, which reloads its mesh with it</must>
</rule>

<rule id="expired_hosts" refs="system.host_daemon">
<when>a host was offline past its certificate's expiry</when>
<must>leave the mesh until it is enrolled again</must>
</rule>
