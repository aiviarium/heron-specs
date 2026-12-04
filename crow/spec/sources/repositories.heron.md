# Repositories, locks and plugin data {#repositories}

Project sources connect a project [workspace](#navigation.nodes.workspace) to the
repositories where its code and assets live. Sources are Git-adjacent in workflow
(browsing files, inspecting diffs, viewing history and acting on changes) without
hard-coding Git.

<rule id="never_assumes_git" refs={[system.console, sources.vcs_neutral_sources]}>
<must_not>assume Git concepts (such as local branches, distributed remotes or Git pull requests) when drawing a project's sources</must_not>
<instead>adapt every label, control and section to the capabilities the repository's plugin declares</instead>
</rule>

<rule id="centralised_locks_native" refs={[system.console, sources.vcs_neutral_sources]}>
<when>a repository uses a centralised model with file locks, such as Lore</when>
<must>display lock ownership, lock state and lock or unlock operations as primary, native elements of the file browser and change views rather than hiding them as secondary metadata</must>
</rule>

<rule id="generic_plugin_statuses_and_actions" refs={[system.console, sources.vcs_neutral_sources]}>
<must>draw repository statuses, check results, badges and actions generically from plugin-supplied data (labels, tones, values and schema-described action inputs) without hard-coding provider-specific UI</must>
</rule>

<rule id="shared_code_and_diff_views" refs={[system.kit, phones_first]}>
<must>present source files and diffs through Crow's shared token-coloured code and diff views, supporting side-by-side and inline diffs on desktop and sideways scrolling without squeezed columns on phones</must>
</rule>
