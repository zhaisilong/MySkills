# {{name}}

<!-- Purpose: the research problem this project addresses and how the work is divided. -->

## Modules

See [modules.tsv](modules.tsv) for the module list. <!-- One or two sentences on how the modules work together; details go in ARCHITECTURE.md. -->

## Where to start

<!-- A newcomer's first step: which guide to read, which pipeline to run. -->

## Local layout

Each module is its own repository. Create one symlink per module under `modules/`; docs in this repository refer to modules as `modules/<module>/...`:

```sh
ln -s /path/to/<module repo> modules/<module>
```

The symlinks under `modules/` are not under version control; everyone creates them for their own paths. Searches must follow symlinks: use `rg -L` or `grep -R`.

## Docs

[Manifesto](MANIFESTO.md) · [Architecture](ARCHITECTURE.md) · [Nomenclature](NOMENCLATURE.md) · [Guide](docs/guide.md) · [Plan](docs/plan.md) · [Changelog](CHANGELOG.md) · [Decisions](DECISIONS.md)
