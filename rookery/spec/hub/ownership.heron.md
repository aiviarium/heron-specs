# Bootstrap and ownership {#ownership}

<rule id="bootstrap" refs="system.server">
<must>take over a new hub as its bootstrap administrator, commit a configuration that registers the node `rookery` with `manage` on the hub's administration, confirm it over a new session, and from then on act as `node:rookery`</must>
</rule>

<rule id="only_writer" refs="system.server">
<must>compute the hub's whole configuration, nodes, links, policy, interfaces and web root, from its own records, overwrite any commit made by someone else, and group its commits to about one a second</must>
</rule>

<rule id="confirmed_commits" refs="system.server">
<must>commit with a confirmation window of at least three times the longest a call may take, 30 seconds unless configured, and confirm over a new session only once its own session still reaches the hub's administration</must>
<then>a bad commit rolls back by itself</then>
</rule>

<rule id="break_glass_credential" refs="system.server">
<must>keep the bootstrap administrator's credential, readable only by Rookery's account on the control host, for break-glass</must>
</rule>
