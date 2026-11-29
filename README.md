<h1><a href="https://github.com/aiviarium/specs"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/aiviarium/.github/main/brand/lockups/lockup-heron-text.svg">
  <img src="https://raw.githubusercontent.com/aiviarium/.github/main/brand/lockups/lockup-heron-text-light.svg" alt="Heron" height="56">
</picture></a></h1>

[![CI](https://github.com/aiviarium/specs/actions/workflows/ci.yml/badge.svg)](https://github.com/aiviarium/specs/actions/workflows/ci.yml)

Specs authored and versioned apart from any implementation, and the docs built from them.

| Folder                       | Holds                                                                     |
| ---------------------------- | ------------------------------------------------------------------------- |
| `specifications/heron/`      | The Heron language, product and command line, as a sealed package         |
| `specifications/authoring/`  | The guide to writing a spec, which `heron` adopts                          |
| `docs/heron/`                | Heron's site: getting started, the how-tos and the concepts, its theme, and the spec it imports |
| `conventions/`               | The house rules for writing the trees here, which ship with none of them  |

More projects' specs go beside them, as `specifications/<project>/` and `docs/<project>/`. A
package is sealed: an implementation such as `aiviarium/heron` imports it at a version, as
`git+https://github.com/aiviarium/specs//specifications/heron@v0`, and can't amend the
spec. Nothing here refers to implementation code.

## Releases

Each package is tagged on its own, with its folder: `specifications/heron/v0.7.0`, and its
docs tree at the same commit, `docs/heron/v0.7.0`. An import of a folder resolves to the
newest tag of its own, and to a plain tag such as `v0.6.0` where the folder has none.

## CI

```sh
scripts/ci.sh                         # builds heron from ../heron, or ../specs-v0
HERON_BIN=/path/to/heron scripts/ci.sh
```

It checks, lints (with the prose lints and Vale, configured by each tree's `.vale.ini`)
and format-checks the workspace, each spec and docs tree and the house rules in `conventions/`, and
renders each tree's docs under `<tree>/.heron/docs/`, its agent export (the package as Markdown files for agents, see
`specifications/heron/tools/docs/agents.heron.md`) under `<tree>/.heron/docs/agents/` with `llms.txt`
at the site's root. Vale is installed from the Go proxy when it isn't on `PATH`.

GitHub Actions runs the same script on every push and pull request to `main`
(`.github/workflows/ci.yml`), with heron built from `aiviarium/heron`'s `main` checked out
beside this repository and Vale required. The spec rendered from this package, at the
version the implementation pins, is published with the implementation's site, at
[aiviarium.github.io/heron/spec](https://aiviarium.github.io/heron/spec/).

## Examples are fixtures

Every `example` node's code block is a complete tree or file. The implementation extracts
its parser and checker fixtures from the examples of `specifications/heron/` and `docs/heron/`, so changing an example
changes what the implementation is tested against. Nothing in this repository checks them
against a copy.

## License

Dual-licensed under MIT (`LICENSE-MIT`) or Apache-2.0 (`LICENSE-APACHE`), at your option.
