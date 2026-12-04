# Page trees, search and ordering {#trees}

Documents are organised as trees of pages attached to each space (personal, team or
project), with child pages nested beneath parent pages.

<rule id="personal_and_space_trees" refs={[system.console, documents.collaborative_pages]}>
<must>provide a personal Documents view showing the person's personal space tree with cross-space favourites pinned first, and a Documents collection inside every team or project space showing that space's tree</must>
</rule>

<rule id="favourites_and_recent" refs={[system.console, documents.collaborative_pages]}>
<must>display Favourites and Recent sections at the top of the documents view, persisting favourites per person on the hub under `client.crow.*` (with local device fallback) and keeping recent pages on the device</must>
</rule>

<rule id="page_search" refs={[system.console, documents.collaborative_pages]}>
<must>search pages by full text through Rookery's entity search (scoped to the current space, or across all readable spaces from personal Documents), displaying matches against already loaded titles until remote results return</must>
</rule>

<rule id="arrange_pages_in_mode_only" refs={[system.console, customisation.arrange_in_place]}>
<must>allow dragging or reordering pages in a document tree only while explicit Arrange mode (entered via Arrange and exited via Done) is active, marking before, after and into drop targets, supporting touch drags by a grip and Alt+arrow keyboard moves, and persisting rank and parent changes to Rookery</must>
</rule>

<rule id="move_to_action" refs={[system.console, documents.collaborative_pages]}>
<must>provide a Move to action in every page's menu so a person can move a page to the top of its space, under another page in the space, or (with `manage` access) into another space without dragging</must>
</rule>

<rule id="consistent_page_menu_and_title" refs={[system.console, documents.collaborative_pages]}>
<must>offer the same page menu wherever a page is listed (favourite, new child page, move, export as Markdown, delete) and initialise new pages with an empty top heading so the hub derives the page title from its first line and updates the tree, trail and tabs</must>
</rule>
