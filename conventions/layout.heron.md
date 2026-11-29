<section id="layout">
The repository holds the specs of more than one project, and the docs built from them.

| Folder                        | Holds                                                                      |
| ----------------------------- | -------------------------------------------------------------------------- |
| `specifications/<project>/`   | One sealed spec package, versioned and released on its own                 |
| `docs/<project>/`             | The project's site: a tree that imports its spec and adds the pages written for its readers |
| `conventions/`                | These house rules, which ship with no package                              |

<rule id="specs_and_docs_apart" refs="heron.actors.author">
<must>keep in a spec package only what the system does, and put getting started, the how-tos, the concepts, the theme and the docs block in the project's docs tree, which imports the package by its folder</must>
<then>a spec's checks, coverage and agent export see only the spec, and the site shows the reader's pages beside it</then>
</rule>

<rule id="package_tags" refs="heron.actors.author">
<must>tag a release of a package with its folder and version, as `specifications/heron/v0.7.0`, and its docs tree at the same commit, as `docs/heron/v0.7.0`</must>
<then>each project here is released on its own, and an import from git resolves to the newest tag of its own folder, as [packages](#heron.language.core_format.imports.packages) say</then>
</rule>

Inside a spec package, the tree is split by [spec domain](#layout.spec_domain), then by concern. Each [spec domain](#layout.spec_domain) is a folder at the top, each
folder holds an index file and one file per concern, and a concern with parts of its own
is a folder again.

| Folder       | Holds                                                                                      |
| ------------ | ------------------------------------------------------------------------------------------ |
| the top      | The vision and the package's goals, its actors and its parts, in `index.heron`, `actors.heron` and `system.heron` |
| `language/`  | The core format, the grammar, [schemas](#heron.language.schemas.kinds.schema), markup, data, APIs, specifications, scripting and the standard packages |
| `cli/`       | One command reference per subcommand of the `heron` command                                |
| `tools/`     | What the language server, prose linting, the docs, the server and the frontend do          |

<term id="spec_domain" aliases={["spec domain"]}>
A top-level folder of the spec: one area of the system with its own readers, such as the
language or the command line.
</term>

<term id="concern_file" aliases={["concern file"]}>
A file that holds one concern of its folder, as one section, one feature or one command.
</term>

<rule id="capabilities_are_features" refs="heron.actors.author">
<must>declare each folder that holds a capability of Heron as a [feature](#heron.language.specifications.context.feature_kind) where the folder is included, with the goals its index declares, as `grammar: feature(grammar.forgiving_syntax) {}`, and each standard package as a feature of its own</must>
<then>the language's areas, the command line, the tools, the docs, the VS Code extension and each standard package are features, and the sections inside them only title parts of their pages</then>
</rule>

<rule id="folder_index" refs="heron.actors.author">
<must>give every folder an `index.heron` that opens with one prose line saying what its scope specifies, and includes the folder's files and folders in reading order</must>
</rule>

<rule id="one_concern_per_file" refs="heron.actors.author">
<must>keep one concern in a file, and split a file into a folder once it holds parts a reader would load apart</must>
</rule>

<rule id="folders_included_as_folders" refs="heron.actors.author">
<must>include every folder as `./name/`, so its name is its [folder scope](#heron.language.core_format.mounts.folder_scope) and its index is mounted under it</must>
<then>a node's path says where its file is, as `language.grammar.lexical`</then>
</rule>

<rule id="acronym_display_names" refs="heron.actors.author">
<while>a folder's name is an acronym, as `cli/`</while>
<must>give its scope a [display name](#heron.language.core_format.naming.display_name) with `@display` in the index that includes the folder, right after the include list, as `@display("CLI") cli {}`</must>
</rule>

<rule id="prose_in_markdown" refs="heron.actors.author">
<must>write a concern whose content is mostly prose, terms and plain rules, their conditions and strengths in words, in a [prose file](#heron.language.core_format.prose_layer.prose_file), with `<term>`, `<rule>` and the other [kind elements](#heron.language.markup.tags.component_tag) where a node needs its kind, and keep in [Heron files](#heron.language.core_format.files.heron_file) the package's indexes and includes, its configuration and its functional content: grammar productions, commands with their arguments, options and exits, APIs, [schemas](#heron.language.schemas.kinds.schema), diagnostics, and rules whose arguments need lists or expressions</must>
<then>a folder mixes both, its `index.heron` including `.heron.md` files beside `.heron` ones: the docs tree's `learn/`, these house rules and the prose concerns of `language/` and `tools/` are [prose files](#heron.language.core_format.prose_layer.prose_file), while `cli/`, the grammar, the standard packages, the screens and every concern with a `diagnostics` section stay in Heron</then>
</rule>

<rule id="folder_lenses" refs="heron.actors.author">
<while>a folder is for some [lenses](#heron.tools.docs.lenses.lens_kind) of the docs alone</while>
<must>mark its scope with `@lens` in the index that includes the folder, right after the include list, as `@lens(contributor) internals {}`</must>
<then>a file that's for some lenses alone carries the mark on its section instead, as the guide, the actors and the system carry `@lens(contributor)`</then>
</rule>

<rule id="site_theme" refs="heron.actors.author">
<must>set the docs block's `theme` to `./theme`, the [theme package](#heron.tools.docs.extending.theme_package) beside the docs tree's [entry point](#heron.language.core_format.files.entry_point) that holds Heron's lockup as its logo, in both of its versions</must>
<then>the spec's site is titled with the lockup, and a user's site keeps the generator's own mark</then>
</rule>

<rule id="folder_names" refs="heron.actors.author">
<must>name a folder with lower-case words joined by underscores</must>
<then>the folder's name is a valid scope name, the start of every path below it</then>
</rule>

<rule id="one_command_per_file" refs="heron.actors.author">
<must>specify each subcommand of the binary as one `command` in a file of its own under `cli/`, declared as an op is, with its parameters</must>
</rule>
</section>
