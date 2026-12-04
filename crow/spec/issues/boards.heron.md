# Issues and boards {#boards}

Projects and teams with a space key hold issues numbered by that key (such as `ACME-14`)
through `rookery.issues`. Crow draws them as live lists and boards using its shared board
interaction model.

<rule id="keyed_spaces_only" refs={[system.console, issues.work_tracking]}>
<must>offer issues only in spaces that have a key (teams and projects, never personal spaces), displaying each issue's stable key, title, workflow state, priority, assignees, labels, estimate, due date, cycle, parent and relations</must>
</rule>

<rule id="workflow_driven_lanes" refs={[system.console, issues.work_tracking]}>
<must>derive board lanes and state semantics from the space's configured workflow states (`rookery.issues.states`) and their categories (`backlog`, `unstarted`, `started`, `completed`, `canceled`), showing each lane's colour mark, name and non-zero count</must>
</rule>

<rule id="board_card_movement" refs={[system.kit, issues.work_tracking]}>
<must>let people reorder and move board cards across lanes by mouse drag (showing a floating ghost and explicit drop slot without selecting the card on drop) and by keyboard (Space to grab and drop, arrow keys to move across cards and lanes, Escape to cancel back to the starting slot while keeping focus on the card)</must>
</rule>

<rule id="board_phone_stacking" refs={[system.kit, phones_first]}>
<when>a board is narrower than 560 px or shown on a [phone](#principles.phone_viewport)</when>
<must>stack lanes into grouped lists where cards render as rows and a long press or card menu opens Move to lane choices in a bottom sheet</must>
</rule>

<rule id="atomic_move_and_live_watch" refs={[system.console, issues.work_tracking]}>
<must>persist a card move's target state and manual rank order together and keep open boards and lists updated live through Rookery's issue watch stream</must>
</rule>

<rule id="issue_descriptions_and_comments" refs={[system.console, issues.work_tracking]}>
<must>edit each issue's description as an attached collaborative Rookery document, support one-level threaded Markdown comments with `@` mentions, resolve `issue://` links by key or identifier, and display the issue's field history</must>
</rule>

<rule id="saved_views_and_filtering" refs={[system.console, issues.work_tracking]}>
<must>support filtering issues by state, category, priority, assignee (including current person and unassigned), label, cycle, parent and text, sorting by manual rank, recency, priority or due date, and saving personal or space-shared views (restricting shared views to managers)</must>
</rule>
