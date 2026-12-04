# Documents and pages {#documents}

Rich-text documents on `rookery.documents` attach to any entity for collaborative editing, and
documents attached to a [space](#projects.spaces.space) or to another page form a tree of pages.

<term id="document">
A rich-text document attached to an entity, supporting live collaborative editing, server-side
edits, format conversion between Markdown, structured content and plain text, and saved versions.
</term>

<term id="page">
A [document](#platform.documents.document) attached to a [space](#projects.spaces.space) or to
another page.
</term>

<term id="toggle">
A collapsible rich-text block whose first line is its summary and whose open state controls whether
the blocks after it are shown.
</term>

| Level on the document | Allows                                                    |
| --------------------- | --------------------------------------------------------- |
| `view`                | Reading content, versions and live sync without writing   |
| `use`                 | Editing, renaming, reordering, and saving or restoring versions |
| `manage`              | Deleting the document, and moving a page to another space |

<rule id="live_documents" refs="system.server">
<must>merge an edit made through `edit` with the live edits of every open replica of the [document](#platform.documents.document), convert between Markdown, structured content and plain text, and keep a version when asked and before each restore</must>
<then>a server-side change and the people editing the document never lose each other's work</then>
</rule>

<rule id="document_access" refs="system.server">
<must>give each [document](#platform.documents.document) the grants of the entity it is attached to, letting `view` read and sync read-only, `use` edit and rename, and `manage` delete it</must>
</rule>

<rule id="pages_tree" refs="system.server">
<must>treat only documents attached to a space or another [page](#platform.documents.page) as movable pages, keeping documents attached to other entities, such as an issue's description, bound to their entity</must>
</rule>

<rule id="page_order" refs="system.server">
<must>order documents attached to the same parent manually by rank, placing each new document last and letting callers place a document before, after or between siblings without rewriting sibling documents</must>
</rule>

<rule id="moving_pages" refs="system.server">
<must>refuse to move a [page](#platform.documents.page) under itself or any of its descendants, require `use` on the page and `use` on the new parent to move within the same space, require `manage` on the page and `use` on the new parent to move to another space, update the moved page to inherit its new parent's grants, and move all of its subpages with it when it moves to another space</must>
</rule>

<rule id="document_index" refs="system.server">
<must>register every [document](#platform.documents.document) in the entity index with its title, space, parent, plain text and entity mentions as references so search finds documents by their words and referenced entities list mentioning documents as backlinks</must>
</rule>

<rule id="mentions_notify" refs="system.server">
<when>a [document](#platform.documents.document) gains a mention of a person</when>
<must>notify that person once in the documents service, not in each plugin</must>
</rule>

<rule id="rich_blocks" refs="system.server">
<must>preserve entity mentions, callouts, task lists, tables and [toggle](#platform.documents.toggle) blocks when converting between Markdown and structured content</must>
</rule>
