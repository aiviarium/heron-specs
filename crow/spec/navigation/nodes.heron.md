# Nodes, purposes and levels {#nodes}

Navigation is a typed tree of nodes contributed by modules and by the shell itself. Each
node declares its semantic role so any shell can place it without guessing from its label.

| Kind         | Meaning                                                                          |
| ------------ | -------------------------------------------------------------------------------- |
| `page`       | One destination surface, optionally filling its container with actions and a dialog layer |
| `section`    | A static heading grouping sibling nodes, optionally foldable, never a destination itself |
| `subject`    | A place with child pages of its own that opens on its first child                |
| `collection` | A list of things from data with search, filters, sorting, grouping and actions   |
| `set`        | A working set of open items within a subject, such as open files or terminals    |

<term id="ref">
A serializable pointer to a domain thing: a namespaced kind, an identifier, an optional
display label and flat string parameters.
</term>

<term id="location">
A stack of navigation segments (each naming a node and optionally a [ref](#navigation.nodes.ref),
a child page and a collection query) plus at most one optional side segment shown beside it.
</term>

<term id="purpose">
A node's role within its enclosing scope: `home` for its landing overview, `browse` for
the content people work in, `operate` for running and watching it, or `configure` for
setting it up.
</term>

<term id="workspace">
A subject or thing that has at least one child node with the `browse` [purpose](#navigation.nodes.purpose),
such as a host or a project.
</term>

<term id="level">
The one navigation scope shown at a time: the root, or the deepest subject or thing on
the [location](#navigation.nodes.location) stack that has more than one child.
</term>

<rule id="node_placement" refs={[system.kit, navigation.one_nav_tree]}>
<must>attach each contributed node either under a parent node or root slot (`apps` or `manage`), or to every thing of a [ref](#navigation.nodes.ref) kind so the node receives that thing as its target, never both</must>
<then>a node whose named parent is absent falls back to `manage` so nothing disappears silently</then>
</rule>

<rule id="builtin_root_places" refs={[system.shell, navigation.one_nav_tree]}>
<must>register Home (the root dashboard with `home` [purpose](#navigation.nodes.purpose)), Mesh (the root section for remote machines and network peers) and Settings (the root subject with `configure` [purpose](#navigation.nodes.purpose), grouped into This app and Hub with About last)</must>
</rule>

<rule id="node_visibility_and_keywords" refs={[system.kit, navigation.one_nav_tree]}>
<must>list a node only while its availability predicate holds, and match its declared keywords beside its label in side-bar search and the command palette</must>
</rule>

<rule id="purpose_placement" refs={[system.shell, shells_decide]}>
<must>use each node's [purpose](#navigation.nodes.purpose) to place children inside a [workspace](#navigation.nodes.workspace), treating an unset purpose inside a workspace as `operate`, while keeping group headings intact for layouts that draw groups</must>
</rule>

<rule id="single_child_stays_put" refs={[system.kit, navigation.one_nav_tree]}>
<when>a subject or thing has only one child page</when>
<must>show that page while keeping the navigation on the parent [level](#navigation.nodes.level) with the item marked</must>
</rule>

<rule id="badges_unusual_only" refs={[system.kit, quiet_ui]}>
<must>display a node's badge only for a count above zero or an unusual state such as a warning or failure, combining child badges on a collapsed view icon so warnings and failures take priority over summed counts</must>
</rule>

<rule id="open_modes" refs={[system.shell, navigation.one_nav_tree]}>
<must>honour a node's declared opening mode in tabbed layouts (`tab` as a replaceable preview, `keep` as its own tab, or `split` in a docked group at the side it was opened from) unless the person overrides it</must>
</rule>

<rule id="page_fill_and_actions" refs={[system.shell, shells_decide]}>
<must>draw a page marked `fill` to the edges of its stage without reading margins, draw declared page actions in the shell's chrome and palette, and mount the page's dialog layer while the page is shown</must>
</rule>

<rule id="page_head_placement" refs={[system.shell, shells_decide]}>
<must>host a stateful page's title control, primary actions, search filter and tools in the shell's head, keeping highest-priority controls inline while space allows and moving overflowing actions to the more menu and wide tools to an attached row below the head</must>
</rule>

<rule id="live_labels_in_trail" refs={[system.kit, navigation.one_nav_tree]}>
<must>label every crumb in the trail, title and tab from the collection item's current name when available, falling back to the [ref](#navigation.nodes.ref) label and then its identifier</must>
<then>renaming a host, project or page updates the trail and open tabs without reopening them</then>
</rule>

<rule id="serialisable_locations" refs={[system.kit, navigation.one_nav_tree]}>
<must>keep every [ref](#navigation.nodes.ref) and [location](#navigation.nodes.location) serializable so shells can preserve them across reloads or encode them into URLs</must>
</rule>

<rule id="modules_move_through_nav" refs={[system.module, shells_decide]}>
<must>navigate solely through the navigation API (`go`, `open`, `setPage`, `setQuery`, `up`, `back`, `forward` and panel calls), never by mutating browser URLs or history directly</must>
</rule>
