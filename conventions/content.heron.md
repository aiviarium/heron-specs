<section id="content">
Where the content of a package goes, beside the layout of its folders.

<rule id="diagnostics_section" refs="heron.actors.author">
<must>write each problem the system reports as an `error` node of its own, in an `errors` section of the concern that reports it, with its prose linking the rule that says when it's reported, and keep the ids the command line prints</must>
<then>one id such as `conflict` can name more than one error, and the docs list them all on one page by id</then>
</rule>

<rule id="user_pages" refs="heron.actors.author">
<must>write what a developer who uses Heron reads first as [authored pages](#heron.language.markup.authored_pages.authored_page) under the docs tree's `learn/`, with no [lens mark](#heron.tools.docs.lenses.lens_mark)</must>
<then>the tutorials, how-tos and concepts are in every lens, for the people who work on Heron too</then>
</rule>

<rule id="grammar_per_concern" refs="heron.actors.author">
<must>hold each concern's tree productions in a `tech.grammar` of its own in that concern's file, every one naming `grammar/heron.ungram` as its `source`</must>
<then>the grammars with that source are together the file, and a production written in two of them fails the test that keeps them equal</then>
</rule>

<rule id="schema_kinds_by_example" refs="heron.actors.author">
<must>show how a standard package's declarations are written in examples, and link to one only from a file that imports its package, as [links](#heron.language.markup.links) into imported packages allow</must>
<then>the declarations themselves, `kind`, `flag` and the other [schema](#heron.language.schemas.kinds.schema) kinds among them, are documented once, in the [schema reference](#heron.tools.docs.reference.schema_reference) that Heron's site has because its spec imports `std/schema`</then>
</rule>
</section>
