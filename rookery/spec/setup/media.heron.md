# Installer media {#media}

<rule id="one_image" refs="system.command_line">
<must>build one image that boots as an ISO and from a USB stick, holding the program, an unattended install, the disk policy and optionally an invite</must>
</rule>

<rule id="flash_safely" refs="system.command_line">
<must>write media only to a whole removable disk with nothing mounted, after the person types its path</must>
</rule>

<rule id="disk_policy" refs="system.command_line">
<must>pick the target disk by the media's policy, never the installer stick, install offline, stage enrolment and power off</must>
</rule>

<rule id="first_boot" refs="system.command_line">
<must>join on first boot with the invite the media holds, or ask for one</must>
</rule>
