# Channels and conversations {#conversations}

Messaging draws `rookery.messages`: channels belonging to spaces alongside direct and
group conversations between people.

<rule id="conversation_kinds" refs={[system.console, messaging.team_conversations]}>
<must>support three conversation kinds: channels scoped to a space (inheriting its access grants), direct conversations between two people (or oneself, unnamed), and group conversations whose members may add people and whose creator or members may remove themselves</must>
</rule>

<rule id="message_actions_and_threads" refs={[system.console, messaging.team_conversations]}>
<must>support posting messages, author-only editing, author or manager deletion, one-level reply threads, emoji reactions, blob attachments, `@` mentions that notify through Rookery, and read-only display for archived conversations</must>
</rule>

<rule id="live_watch_and_read_state" refs={[system.console, quiet_ui]}>
<must>stream live updates for open conversations, paginate message history cleanly, track each person's read position per conversation and surface unread indicators only when unread messages exist</must>
</rule>

<rule id="shared_composer_and_media" refs={[system.kit, phones_first]}>
<must>use Crow's shared quiet composer (Enter to send, Shift+Enter for a new line, plain-text paste, trigger pickers as sheets on phones) and media viewer (dialog with arrow keys on desktop, bottom sheet with horizontal swipes on phones) for conversation input and attachments</must>
</rule>
