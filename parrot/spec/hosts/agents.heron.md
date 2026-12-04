# The agents feature {#agents}

A host that runs the service needs the agent CLIs too. A second feature of the plugin installs them, so
that a host gets the service and the CLIs with two features of one profile, and each can be used without the
other.

<rule id="agents_feature" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>give the plugin a second feature, `agents`, that installs the agent CLIs a profile chooses, Claude Code, Codex, opencode, Pi and Gemini CLI, one setting for each, as the account the agent CLIs are signed in as; choose Claude Code and Codex unless the profile says otherwise</must>
<then>a host gets its CLIs from the same profile as its service, and a host that has its own CLIs leaves the feature out</then>
</rule>

<rule id="agents_stay_current" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>install the latest release of each chosen CLI from its vendor's own channel, install again on an apply when the installed version is not the latest, never pin a version, and leave the CLI's own update channel on</must>
<then>a CLI stays current whether it is updated by an apply or by itself, and an apply that finds it current changes nothing</then>
</rule>

<rule id="agents_verify" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>run each CLI's version command as the agent account after installing it, fail the apply naming the CLI and what it said when it doesn't run, and link it onto the system path, so that the service and the host's sessions find it</must>
</rule>

<rule id="agents_check_downloads" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>check the checksum of a CLI that comes as an archive against its registry's, and install a CLI that comes as an npm package without running its lifecycle scripts, as the agent account</must>
<then>installing a CLI never runs a package's code as root</then>
</rule>

<rule id="agents_remove_only_its_own" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>remove a CLI a profile no longer chooses only when the feature installed it, which a marker it keeps for each CLI shows, and remove only the files and the link it made</must>
<then>a CLI a person installed by hand stays where it is</then>
</rule>

<rule id="agents_terminal_profiles" refs={[system.rookery_plugin, runs_on_rookery_hosts]}>
<must>bring [terminal profiles](#rookery.terminals.trees.profile) for the CLIs the host has no profile for</must>
<then>such a CLI can be offered as an [agent in a terminal](#terminals)</then>
</rule>

<rule id="agents_hold_no_credentials" refs={[system.rookery_plugin, agents_where_code_is]}>
<must_not>take a CLI's credentials in the feature's config, which a host's records and its clients can read</must_not>
<instead>leave signing in to [the service](#signin), which runs the CLI's own login</instead>
</rule>
