<howto id="adopt_a_guide" @display="Adopt or write a guide">
A guide is a set of rules for whoever writes a spec and whoever builds from it, shipped as a
package that exports a macro. Importing the package adds nothing to your tree; invoking the
macro where the rules go adopts them, bound to your own actors.

<step id="import_the_guide">
Import the guide's package, as `git+https://github.com/aiviarium/specs//specifications/authoring@v0`
for Heron's authoring guide. The import makes the macro visible and changes nothing else:
no page, no count and no lint.
</step>

<step id="invoke_the_macro">
Invoke the macro in the section the rules go in, with your actors as its arguments, as
`authoring.rules(author = actors.author, implementer = actors.implementer)`. The rules it
produces are your tree's own: they take the section's paths, show on its page and count in
your checks and lints. Heron's authoring guide links Heron's terms, so a tree that adopts it
imports Heron's spec too, `git+https://github.com/aiviarium/specs//specifications/heron@v0`.
</step>

<step id="write_a_guide">
To write a guide of your own, declare a macro whose parameters are the actors its rules
bind, each a `Ref(actor)`, and whose template writes the rules with `$name` where each actor
goes. Put it in a [sealed package](#heron.language.core_format.imports.packages.sealed_package), so a tree that adopts it can't change it, and adopters
invoke it as they invoke Heron's.

<example id="guide_macro" @display="A guide and a spec that adopts it">
```heron
import = ["std/schema@1", "std/doc@1"]

writer: actor {{ Writes the spec. }}

/// The rules of the house guide, for whoever writes a spec.
house_guide(author: Ref(actor)): macro = (heron)"""
  one_behaviour: rule($author) {
    should {{ state one behaviour in a rule, and two obligations as two rules }}
  }
  """

guide: section {
  house_guide(author = writer)
}
```
</example>
</step>
</howto>
