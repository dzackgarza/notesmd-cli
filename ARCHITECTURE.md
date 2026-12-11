# Architecture: NotesMD CLI

Inspected repository: `dzackgarza/notesmd-cli`. Source revision: [`9e940ac310b5efd28b7a180ad6dc9b7c441f56e0`](https://github.com/dzackgarza/notesmd-cli/tree/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0). Inspection date: 2026-12-11.

A Go command-line application for reading, searching, creating, editing, moving and deleting Markdown notes in Obsidian-compatible vaults. Commands combine direct filesystem operations, JSON vault/default configuration, YAML frontmatter editing, terminal selection, and optional editor or Obsidian URI launch.

GitHub identifies a fork of Yakitrak/notesmd-cli. The Cobra/action/Obsidian-adapter architecture is inherited and maintained in this fork; current source adds or retains direct file operations, configurable discovery and machine-readable search. Vendored Go dependencies are distinguished from application code. Historical line-level authorship is not inferred.

This is a source-derived account of the implemented system. The source links are immutable. The model describes code structure and configured behavior; no application build, external service, or workload was executed for this documentation change.

## Navigation

- [Canonical LikeC4 model](docs/architecture/model.c4)
- [Generated diagrams and model navigation](docs/architecture/README.md)
- [Native JSON model](docs/architecture/model.json)
- [Tracked source ownership census](docs/architecture/source-files.csv)

## Entrypoints and composition

main calls cmd.Execute. Cobra command init functions register vault management, default selection, note create/daily/open/print/list/search/search-content/move/delete/frontmatter commands and construct concrete Vault, Note, Uri and FuzzyFinder implementations for the action layer. [main.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/main.go); [cmd/root.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/root.go); [cmd/create.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/create.go); [cmd/search_content.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/search_content.go); [cmd/add_vault.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/add_vault.go)

## Subsystems and responsibilities

| Model element | Responsibility and owned state | Implementation |
| --- | --- | --- |
| `project.tests` — Regression tests and mocks | Exercises command parsing/output, action orchestration, vault discovery/configuration, file traversal, frontmatter and link behavior using Go tests and interface mocks. | [pkg/actions/create_test.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/create_test.go); [pkg/obsidian/note_test.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note_test.go); [cmd/search_content_test.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/search_content_test.go) |
| `project.cli` — Cobra command surface | Registers subcommands/flags, resolves explicit versus configured editor preference, detects interactive terminal output, constructs adapters and reports action errors or output. | [cmd/root.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/root.go); [cmd/editor.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/editor.go); [cmd/search_content.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/search_content.go) |
| `project.actions` — Note workflows | Coordinates interfaces for note creation/daily templates, read/print/list, search, move/delete, opening and frontmatter editing. | [pkg/actions/create.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/create.go); [pkg/actions/move.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/move.go) |
| `project.actions.mutations` — Create, daily, move and delete workflows | Resolves vault defaults and paths; validates destination paths; creates parent directories; applies append/overwrite semantics; builds daily filenames from configured date formats/templates; moves or removes notes and updates links after a move. | [pkg/actions/create.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/create.go); [pkg/actions/daily.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/daily.go); [pkg/actions/move.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/move.go) |
| `project.actions.discovery` — Read, search and output workflows | Prints note contents and optional linked mentions, lists directory entries, searches note names or content, and chooses interactive fuzzy selection versus text/JSON output with optional pagination. | [pkg/actions/search_content.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/search_content.go); [pkg/actions/print.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/print.go); [pkg/actions/search.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/search.go) |
| `project.actions.frontmatter_ops` — Frontmatter workflow | Loads a note, selects print/edit/delete operation, delegates YAML manipulation to the frontmatter library and writes the reconstructed note via NoteManager. | [pkg/actions/frontmatter.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/frontmatter.go) |
| `project.vault` — Vault configuration and filesystem adapters | Owns platform configuration discovery, vault registry/default state, note storage/discovery and the filesystem path policy. | [pkg/obsidian/vault.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault.go); [pkg/obsidian/note.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go) |
| `project.vault.registry` — Vault/default registry and platform location | Resolves absolute vault paths directly or names through Obsidian JSON; lists/adds/removes registered vaults; persists default vault/open mode; locates native, Flatpak, Snap and WSL configuration and translates Windows mount paths. State: CLI configuration JSON and Obsidian vault registry JSON are separate persistent stores; registry removal also clears a matching CLI default. | [pkg/obsidian/vault_registry.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_registry.go); [pkg/obsidian/vault_default_name.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_default_name.go); [pkg/config/obsidian_path.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/config/obsidian_path.go) |
| `project.vault.storage` — Note storage and discovery | Reads/writes note contents, renames/removes files, walks read-only discovery with symlink-following godirwalk, searches filename/content snippets, and finds backlinks sorted by modification time. Read-only listing/search filters hidden directories and Obsidian exclusion rules. Mutation traversals use standard filepath walking. State: Markdown files in caller-selected vaults; searches assemble transient result slices. | [pkg/obsidian/note.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go); [pkg/obsidian/list.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/list.go) |
| `project.vault.policy` — Path, note naming and link rules | Validates relative paths by cleaned absolute prefix containment, reads per-vault default-folder/daily/exclusion settings, normalizes suffixes and separators, builds wikilink/Markdown replacements and backlink patterns, and evaluates ignore patterns. | [pkg/obsidian/path_validation.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/path_validation.go); [pkg/obsidian/config.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/config.go); [pkg/obsidian/utils.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/utils.go) |
| `project.frontmatter` — YAML frontmatter transformation | Parses frontmatter separately from the body, formats maps, sets/deletes keys, supports explicit boolean and bracketed-list command values, and reconstructs the full Markdown document. | [pkg/frontmatter/frontmatter.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/frontmatter/frontmatter.go) |
| `project.interaction` — Terminal selection and external opening | Adapts go-fuzzyfinder, constructs URL-escaped obsidian URIs and asks the OS to open them, or runs EDITOR (vim fallback) with argument splitting, recognized wait flags and inherited terminal streams. | [pkg/obsidian/fuzzyfinder.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/fuzzyfinder.go); [pkg/obsidian/uri.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/uri.go); [pkg/obsidian/utils.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/utils.go) |
| `project.vendored` — Vendored Go dependency implementation | Contains the pinned dependency source selected by go.mod/go.sum: command parsing, terminal UI/encoding, filesystem walking, platform opening, serialization and testing. Release builds explicitly use -mod=vendor; these libraries are dependency implementation, not application-owned vault workflows. Ownership: Third-party Go dependency source copied under vendor; module identities and versions are declared by go.mod/go.sum. | [go.mod](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/go.mod); [.goreleaser.yml](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/.goreleaser.yml) |
| `project.engineering` — Build, lint and release configuration | Defines cross-platform binary builds, Go tests/lint/security checks, formatting hooks and GoReleaser packaging. Release configuration retains upstream package-manager destinations and publishes only when invoked by its workflow. | [Makefile](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/Makefile); [.goreleaser.yml](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/.goreleaser.yml); [.github/workflows/ci.yml](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/.github/workflows/ci.yml) |

## Concrete execution and data flows

### Direct note mutation

Cobra constructs concrete adapters. Create/daily workflows resolve the configured vault and per-vault defaults, validate paths and write files directly. Move resolves and validates old/new paths, renames the note and then rewrites matching links in the vault. Optional open behavior chooses a URI or editor adapter; filesystem persistence precedes opening. [cmd/create.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/create.go); [pkg/actions/create.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/create.go); [pkg/actions/daily.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/daily.go); [pkg/actions/move.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/move.go); [pkg/obsidian/note.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go)

### Discovery and machine-readable search

Read-only traversal follows directory symlinks via godirwalk and applies hidden-directory/user-ignore rules. The note adapter returns relative paths or line snippets; the action layer selects an interactive fuzzy picker or noninteractive output based on flags, output format, pagination and terminal state. JSON output records file, line, content and match type, with pagination metadata when requested. [pkg/obsidian/note.go:walkReadOnly and SearchNotesWithSnippets](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go); [pkg/actions/search_content.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/search_content.go); [cmd/search_content.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/cmd/search_content.go)

### Registry and metadata persistence

Vault names resolve through Obsidian registry JSON unless an absolute vault path was supplied. CLI defaults are stored separately. Frontmatter operations read a note, use the YAML adapter to transform its header and call SetContents to persist the document body plus rebuilt metadata. [pkg/obsidian/vault_path.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_path.go); [pkg/obsidian/vault_registry.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_registry.go); [pkg/obsidian/vault_default_name.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_default_name.go); [pkg/actions/frontmatter.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/actions/frontmatter.go); [pkg/frontmatter/frontmatter.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/frontmatter/frontmatter.go)

## State, authorization, and process boundaries

The CLI has caller filesystem/process authority and no HTTP service or user/account authorization layer. ValidatePath implements lexical relative-path containment; discovery deliberately follows directory symlinks. These are distinct mechanisms: the source does not establish a filesystem sandbox. File mutations, registry writes and external editor/URI execution are separate observable boundaries. [pkg/obsidian/path_validation.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/path_validation.go); [pkg/obsidian/note.go:walkReadOnly](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go); [pkg/obsidian/vault_registry.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_registry.go); [pkg/obsidian/utils.go:OpenInEditor](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/utils.go)

Persistent state is Markdown files, per-vault Obsidian app/daily settings, Obsidian vault registry and CLI defaults. Note search/backlink results and fuzzy selection are in-memory. External editors inherit terminal streams; URI launch is delegated to the OS; WSL platform discovery invokes cmd.exe only from its platform-specific branch. [pkg/obsidian/config.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/config.go); [pkg/obsidian/vault_default_name.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/vault_default_name.go); [pkg/obsidian/note.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/note.go); [pkg/obsidian/uri.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/obsidian/uri.go); [pkg/config/obsidian_path.go](https://github.com/dzackgarza/notesmd-cli/blob/9e940ac310b5efd28b7a180ad6dc9b7c441f56e0/pkg/config/obsidian_path.go)

## External dependencies

| Boundary | Responsibility outside the repository | Interface |
| --- | --- | --- |
| Obsidian desktop and OS URL handler | Receives obsidian:// open URIs through the platform URL opener. Direct note writes do not require this process. | open-golang OS command |
| Configured text editor | Runs the selected EDITOR executable with inherited standard streams and waits for process completion. | exec.Command argv |
| Windows configuration discovery | In WSL, cmd.exe provides Windows APPDATA so the adapter can locate the Windows Obsidian registry. | cmd.exe /c echo %APPDATA% |

## Source coverage and exclusions

The inspected Git tree contains **866 tracked paths**. The CSV assigns **794 implementation, configuration, build, or test paths** to one primary model element each. Cross-cutting calls and shared state appear as relationships in the model. A primary owner is an indexing decision; it is not a claim that the file has only one responsibility. The census is a coverage check, not a claim that every source line was semantically read.

| Classification | Tracked paths |
| --- | ---: |
| build-configuration | 12 |
| documentation | 68 |
| excluded | 4 |
| implementation | 46 |
| test | 31 |
| vendored | 705 |

### Explicit exclusions

| Tracked path or prefix group | Count | Reason |
| --- | ---: | --- |
| `.github/` | 3 | Contribution templates; not used as architecture evidence. |
| `LICENSE` | 1 | Repository prose, authored content, translation catalog, or asset; not executable architecture source |
| `MIGRATION.md` | 1 | Repository prose, authored content, translation catalog, or asset; not executable architecture source |
| `README.md` | 1 | Repository prose, authored content, translation catalog, or asset; not executable architecture source |
| `docs/` | 1 | Repository prose, authored content, translation catalog, or asset; not executable architecture source |
| `vendor/` | 65 | Dependency prose/license metadata; executable vendored source remains in the census. |

All tracked paths were classified before exclusions were counted. Generated source used by the implementation remains in the CSV with a generated role; authored corpora and generated data records are represented by their producer/consumer subsystem rather than expanded into diagram nodes.

## Regenerating the views

The canonical artifact is `docs/architecture/model.c4`. LikeC4 1.61.1 creates the checked-in Markdown/Mermaid and JSON exports. Run from the repository root with Node.js 22.23.3 or newer:

```sh
npx --yes likec4@1.61.1 validate --max-warnings 0 docs/architecture
npx --yes likec4@1.61.1 export markdown docs/architecture
npx --yes likec4@1.61.1 export json --pretty --skip-layout -o docs/architecture/model.json docs/architecture
```

When implementation changes, update semantic responsibilities, source links and relationship evidence first; then regenerate both native exports and the source ownership census.
