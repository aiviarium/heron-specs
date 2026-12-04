# Block editing, links and versions {#editing}

Pages use a structured block editor that behaves like a native text field first, layering
rich blocks, toggles, mentions, wiki links, outline, links back and version history on top.

<rule id="block_editing_and_slash" refs={[system.console, documents.collaborative_pages]}>
<must>support block editing with paragraphs, headings, lists, to-dos, callouts, syntax-highlighted code blocks, tables (with Tab cell navigation, adding rows past the end, column resizing and row/column commands), uploaded or linked images, file blocks, Markdown paste and export, and a `/` slash menu for inserting blocks</must>
</rule>

<rule id="toggle_blocks" refs={[system.console, documents.collaborative_pages]}>
<must>support collapsible toggle blocks (a visible summary line folding nested blocks, round-tripping with Markdown) whose folded state syncs as a shared edit for writers while remaining local for read-only readers</must>
</rule>

<rule id="block_reordering" refs={[system.console, documents.collaborative_pages]}>
<must>let writers reorder blocks via a drag handle on mouse or touch and via Mod+Shift+Up and Mod+Shift+Down on the keyboard</must>
</rule>

<rule id="mentions_and_wiki_links" refs={[system.console, documents.collaborative_pages]}>
<must>provide `@` person mention suggestions (inserting user references that trigger hub notifications) and `[[` wiki-link suggestions (inserting `document://` links that open the target page on click or Mod+Enter)</must>
</rule>

<rule id="backlinks_and_outline" refs={[system.console, documents.collaborative_pages]}>
<must>provide a live heading outline aside for jumping within the page and a Linked from aside listing every page that links back to the current page</must>
</rule>

<rule id="versions_and_restore" refs={[system.console, documents.collaborative_pages]}>
<must>let people save named versions of a page, preview saved versions in an aside, and restore a version after confirmation as a live edit propagated to every open collaborator</must>
</rule>

<rule id="editor_context_menu" refs={[system.console, phones_first]}>
<must>open the editor's formatting, clipboard, Turn into and table menu on right-click or touch long press as a popover on desktop and a bottom sheet on phones, keeping focus and Escape isolated to the menu</must>
</rule>
