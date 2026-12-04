# Files and code {#code}

<rule id="file_streams" refs="system.host_daemon">
<must>read and write files as byte streams, refusing a write whose expected revision no longer matches, so an editor detects a conflict instead of overwriting</must>
</rule>

<rule id="language_servers" refs="system.host_daemon">
<must>run a language server next to the files it serves, as the agent account, and relay its standard input and output over a byte stream to the caller</must>
<then>an editor in any client gets completion and diagnostics from the host's own toolchain</then>
</rule>
