# CCL for Zed

Language support for modern Cerner Command Language (CCL) in
[Zed](https://zed.dev/), backed by a structured Tree-sitter grammar.

The extension recognizes `.ccl` and `.prg` files and provides:

- Syntax highlighting for CCL programs, queries, ReportWriter sections,
  directives, comments, literals, reserved variables, and documented built-in
  functions.
- Syntax-aware indentation and semicolon comment toggling.
- Bracket matching, outlines, and text objects.
- Structured parsing for declarations, records, subroutines, control flow,
  queries, set operations, DML, transactions, and ReportWriter constructs.

The grammar targets currently documented CCL 9.05+ syntax. It intentionally
does not preserve permissive or malformed behavior from legacy editor
grammars: completed unsupported syntax remains visible as a Tree-sitter error.

## Install as a Zed development extension

Clone this repository and use [the checked-in manifest](editors/zed/extension.toml)
as-is. Zed fetches the pinned parser commit from GitHub and builds it locally.

1. Open Zed or Zed Preview.
2. Run `zed: install dev extension` from the command palette.
3. Select the `editors/zed` directory from this repository.
4. Open a `.ccl` or `.prg` file and confirm that the language selector shows
   **CCL**.

After pulling an updated pin, run `zed: install dev extension` again and select
the same `editors/zed` directory. To verify the parser checkout, run this from
the repository root and compare the result with `rev` in the manifest.

```sh
git --git-dir=editors/zed/grammars/ccl/.git rev-parse HEAD
```

### Use a local grammar checkout

To test a parser commit from a local clone, edit the `[grammars.ccl]` section of
`editors/zed/extension.toml`:

```toml
[grammars.ccl]
repository = "file:///absolute/path/to/zed-ccl"
rev = "REPLACE_WITH_PARSER_COMMIT_SHA"
path = "tree-sitter-ccl"
```

Point the URL at the root of the local Git repository. Use `git rev-parse HEAD`
in that clone if you want its current commit. Include the generated parser files
in the commit because Zed builds from the pinned Git revision.

### Reset the cache when switching grammar sources

Zed stores a grammar checkout and compiled WebAssembly file under the ignored
`editors/zed/grammars/` directory. An existing checkout can prevent installation
if its cached Git origin differs from the manifest URL.

1. Set the new grammar source and revision in the manifest. To switch back to
   GitHub, restore the checked-in `[grammars.ccl]` values.
2. If `editors/zed/grammars/` exists in the checkout you install from, move the
   entire directory aside. This clears both the `ccl/` checkout and `ccl.wasm`
   from the install location.
3. Run `zed: install dev extension` again and select `editors/zed`. Zed recreates
   the cache from the new source.

## Development

The Zed wrapper lives under `editors/zed/`. The Tree-sitter grammar, scanner,
generated parser sources, corpus, and fixtures live under `tree-sitter-ccl/`.

Use Node.js 22 and run the parser validation suite with:

```sh
cd tree-sitter-ccl
npm install
npm run check
npm run check:generated
```

`npm run check` regenerates the parser, runs the exact-tree corpus, checks all
positive and negative fixtures, validates the stable parser node contract, and
compiles the Zed queries with their capture assertions.

See [`docs/syntax-sources.md`](docs/syntax-sources.md) for the evidence ledger
that maps implemented constructs to Oracle documentation and tests.

## Scope

This project provides grammar-based editor support only. It does not include
an LSP, formatter, CCL execution integration, or semantic validation of
Millennium tables, columns, code sets, and PLAN relationships.

## Acknowledgments

Thanks to **Justin J. Clark** and the contributors to the original Visual Studio
Code extension. Its TextMate grammar and project history helped identify CCL
constructs worth investigating while this parser was being developed.

The Tree-sitter grammar in this repository was implemented independently
against current Oracle Health documentation. The original VS Code grammar was
used as a source of leads, not as a syntax or compatibility contract.

## License

MIT. See [`editors/zed/LICENSE`](editors/zed/LICENSE) and
[`tree-sitter-ccl/LICENSE`](tree-sitter-ccl/LICENSE).
