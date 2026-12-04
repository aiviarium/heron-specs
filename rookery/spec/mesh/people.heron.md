# People's machines {#people}

<rule id="join_with_invite" refs="system.command_line">
<must>join a person's machine with an invite: make a key pair, get a `user` certificate and sign in</must>
</rule>

<rule id="invite_lifetime" refs="system.server">
<must>make machine invites that last a day and name no person, and let the first renewal after sign-in claim the machine for the person who signed in</must>
</rule>

<rule id="user_space_mesh" refs="system.command_line">
<must>run the mesh in user space by default, needing no TUN device, root or daemon, and run the system's mesh daemon only when asked</must>
</rule>

<rule id="browser_proxy" refs="system.command_line">
<may>run a SOCKS5 proxy onto the mesh, for a browser on that machine</may>
</rule>
