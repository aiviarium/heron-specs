# People, handles and mentions {#people}

<term id="handle">
A person's unique, lower-case name for mentions, as `@ada`: the provider's login unless they
change it.
</term>

<rule id="profile" refs="system.server">
<must>keep one record per person with a [handle](#people.people.handle), a name, an avatar, pronouns and an email address, and keep preferences such as time zone and locale as their `user` settings</must>
</rule>

<rule id="user_entities" refs="system.server">
<must>register the entity scheme `user://<id>`, indexed by name and handle, so people show in search and resolve as entities</must>
<then>a mention is a link to the person's URI, and a rename breaks none</then>
</rule>

<rule id="ranked_search" refs="system.server">
<must>rank a search for people by handle prefix, then name prefix, then substring, among the people the caller may see: everyone for members of the server, a space's members for its guests</must>
</rule>

<rule id="one_admin_rule" refs="system.server">
<must>count a person as an administrator who is in a group the server's configuration names for administrators, as the hub forwards it, or in Magpie's own administrators group, and say which one applies</must>
<then>the hub's grants and Magpie agree, since both read the same groups</then>
</rule>

<rule id="record_before_sign_in" refs="system.server">
<must>let an administrator make the record of a person who has not signed in yet, by their principal, with a name and an email address, and answer an existing record unchanged</must>
<then>someone just invited at their identity provider can be put in groups at once, and their first sign-in finds that record by principal instead of making a second</then>
</rule>

<rule id="who_am_i" refs="system.server">
<must>tell a client who its caller is, their principal, name, handle and avatar, so a shell can show the person instead of guessing</must>
</rule>

<rule id="peer_guests" refs="system.server">
<while>a caller reaches the server through a peer hub, as `peer:<hub>/user:<sub>`</while>
<must>treat them as a guest: shown in search and mentions with their hub's name, given no personal settings layers, and granted space access like anyone else</must>
</rule>
