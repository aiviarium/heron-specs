<h1><a href="https://github.com/aiviarium/specs"><picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/aiviarium/.github/main/brand/lockups/lockup-heron-text.svg">
  <img src="https://raw.githubusercontent.com/aiviarium/.github/main/brand/lockups/lockup-heron-text-light.svg" alt="Heron" height="56">
</picture></a></h1>

[![CI](https://github.com/aiviarium/specs/actions/workflows/ci.yml/badge.svg)](https://github.com/aiviarium/specs/actions/workflows/ci.yml)

Specs authored and versioned apart from any implementation, and the docs built from them.

| Folder             | Holds                                                                     |
| ------------------ | ------------------------------------------------------------------------- |
| `heron/spec/`      | The Heron language, product and command line, as a sealed package         |
| `heron/docs/`      | Heron's site: getting started, the how-tos and the concepts, its theme, and the spec it imports |
| `sparrow/spec/`    | The Sparrow protocol, its Web and Hub profiles and hub administration      |
| `sparrow/docs/`    | Sparrow's site                                                            |
| `rookery/spec/`    | Rookery: hosts, the mesh, its shared services, plugins and terminals      |
| `rookery/docs/`    | Rookery's site                                                            |
| `rookery/planning/` | Open questions about Rookery's spec, a planning tree that imports it    |
| `crow/spec/`       | Crow: the app framework, shells, widgets, Rookery console and agent UI    |
| `crow/docs/`       | Crow's site                                                               |
| `crow/planning/`   | Open questions about Crow's spec, a planning tree that imports it         |
| `parrot/spec/`     | Parrot: the agent service, sessions, turns, providers and Rookery hosts   |
| `parrot/docs/`     | Parrot's site                                                             |
| `magpie/spec/`     | Magpie: its node and slice, services, projects, people, installs, and the storage contract of its primitives |
| `authoring/spec/`  | The guide to writing a spec, which `heron` adopts                          |
| `conventions/`     | The house rules for writing the trees here, which ship with none of them  |

Plans for these projects live here, as a planning tree beside a spec while its questions are
open, or as issues. The implementation repositories keep no plan files, and their CI fails on
one, as `scripts/ci.sh` does here.

More projects go beside them, each as `<project>/spec/` and, where it has a site,
`<project>/docs/`. A
package is sealed: an implementation such as `aiviarium/heron` imports it at a version, as
`git+https://github.com/aiviarium/specs//heron/spec@v0`, and can't amend the
spec. Nothing here refers to implementation code.

## Releases

Each package is tagged on its own, with its folder: `heron/spec/v0.7.0`, and its docs tree
at the same commit, `heron/docs/v0.7.0`. An import of a folder resolves to the
newest tag of its own, and to a plain tag such as `v0.6.0` where the folder has none.

## CI

```sh
scripts/ci.sh                         # builds heron from ../heron, or ../specs-v0
HERON_BIN=/path/to/heron scripts/ci.sh
```

It checks, lints (with the prose lints and Vale, configured by each tree's `.vale.ini`)
and format-checks the workspace, each spec and docs tree and the house rules in `conventions/`, and
renders each tree's docs under `<tree>/.heron/docs/`, its agent export (the package as Markdown files for agents, see
`heron/spec/tools/docs/agents.heron.md`) under `<tree>/.heron/docs/agents/` with `llms.txt`
at the site's root. Vale is installed from the Go proxy when it isn't on `PATH`.

GitHub Actions runs the same script on every push and pull request to `main`
(`.github/workflows/ci.yml`), with heron built from `aiviarium/heron`'s `main` checked out
beside this repository and Vale required. A pull request's run finishes within 5 minutes of the push, and a
change to the script or the workflow keeps to that budget. Every project's docs tree is published from here, at
[aiviarium.helight.dev](https://aiviarium.helight.dev/): Heron's at
[/heron/](https://aiviarium.helight.dev/heron/), with the versions heron has released under
`/heron/v/`. `.github/workflows/pages.yml` builds it with `scripts/pages.sh` on every push to
`main` and once a day.

## Examples are fixtures

Every `example` node's code block is a complete tree or file. The implementation extracts
its parser and checker fixtures from the examples of `heron/spec/` and `heron/docs/`, so changing an example
changes what the implementation is tested against. Nothing in this repository checks them
against a copy.

## License

Dual-licensed under MIT (`LICENSE-MIT`) or Apache-2.0 (`LICENSE-APACHE`), at your option.
