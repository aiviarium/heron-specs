# Addresses, names and the edge {#addresses}

<rule id="address_range" refs="system.server">
<must>allocate overlay addresses from the range set at install, `10.42.0.0/16` unless given, keeping its first `/24` for infrastructure</must>
</rule>

<rule id="mesh_names" refs="system.server">
<must>hand out with the mesh configuration the names `hub.mesh.internal` for the hub and `id.mesh.internal` for a private identity provider, and serve hosts' names from the lighthouse</must>
</rule>

<rule id="mesh_tls" refs="system.server">
<must>sign the hub's certificate for its mesh name with a certificate authority of its own, constrained to `mesh.internal` and the names it serves, and keep the hub's key</must>
<then>the pin that hosts, the server and the command line check never changes</then>
</rule>

<rule id="mtu" refs="system.server">
<must>configure an MTU of 1300 on the mesh and refuse one below 1280</must>
<rationale>a QUIC first packet of 1252 bytes has to fit through the overlay</rationale>
</rule>

## The client edge {#edge}

People reach the hub and the identity provider without the mesh, on an edge address: the
server's public address unless the install is given another tunnel's address, a relay host,
or no edge at all for a private server.

<rule id="edge_names" refs="system.command_line">
<must>name the edge `hub.<domain>` and `id.<domain>` for a given domain, or, without one, the edge address under `sslip.io`, which needs no DNS work</must>
</rule>

<rule id="edge_certificates" refs="system.server">
<must>serve Let's Encrypt certificates on a public edge, fetched over HTTP-01, keeping the hub's own key so its pin stays the same, and certificates of its own authority on any other edge</must>
</rule>

<rule id="no_anonymous_on_edge" refs="system.hub">
<must>accept anonymous sessions, for joining with an invite, only on loopback and the mesh, never on the edge or through a relay</must>
</rule>

<rule id="connect_link" refs="system.command_line">
<must>print, after an install and in the server's status, a `sparrow://connect` link with the hub's edge URL and the key of its web root</must>
</rule>

## Firewall {#firewall}

Groups are by role, never by person. Rookery writes each host's inbound firewall:

| From                                                | To                         | Ports                         |
| --------------------------------------------------- | -------------------------- | ----------------------------- |
| `host`, `nest`, `machine`, `rookery`, `user`, `ops` | `hub`                      | The hub's port, UDP and TCP   |
| `user`, `ops`                                       | `hub`, the identity provider | 443                         |
| A relay host, by its overlay address                | `hub`, the edge proxy      | 80, 443                       |
| `ops`                                               | Every host                 | 22                            |
| `nest`                                              | Its own machines           | What its provisioners need    |
| Everyone                                            | `lighthouse`               | The mesh and DNS              |

<rule id="config_revert" refs="system.host_daemon">
<when>it is given new mesh configuration</when>
<must>apply it, open a fresh connection to the hub's mesh address over the new configuration, and accept the confirmation only after that probe succeeds; revert to the previous configuration unless confirmed within the window</must>
<then>a bad mesh configuration can't cut a host off for good</then>
</rule>

<rule id="confirm_retries" refs="system.server">
<must>retry a confirmation until the last tenth of its window, log a host that reverted, and try that host again after five windows</must>
</rule>

<rule id="containers_on_mesh" refs="system.host_daemon">
<must>give the instances a nest makes their own mesh identity, and let containers inside an instance use the instance's</must>
</rule>
