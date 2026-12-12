# Nomenclature

Project-wide terms and identifier rules. A module's NOMENCLATURE.md only adds module-specific entries and never contradicts this file. New names follow these rules; names that predate a rule are kept and need not be renamed.

## Terms

One word per concept.

| Term | Definition | Allowed aliases |
| --- | --- | --- |
| module | A self-contained Git repository providing one tool that can work with upstream, downstream, and sibling modules | none |
| vendors module | A module that adapts upstream repositories maintained by others, named `<project>_vendors` | none |
| upstream | A repository maintained by others and adapted by a vendors module | none |

## Identifiers

<!-- One section per kind of identifier: format, parsing, valid and invalid examples, where it is used, and where the validation code lives. The section below is an example; adapt or delete it. -->

### Example: canonical model names

New models are registered as `<family>_<version>[_<variant>]`:

- Family: starts with a lowercase letter; words separated by underscores, each made of lowercase letters and digits, and none of the form `v` plus digits.
- Version: `v` followed by a decimal number without leading zeros, such as `v0`, `v1`, `v12`.
- Variant (optional): a single alphanumeric word starting with a lowercase letter, not of the form `v` plus digits.

Parse from the right: if the last segment is a version, there is no variant; otherwise the last segment is the variant and the one before it must be the version. Everything left of the version is the family.

- Valid: `protein_mpnn_v1` is `protein_mpnn` + `v1`; `protenix_v1_mini` is `protenix` + `v1` + `mini`.
- Invalid: `protenix_v1_extra_fast` (multi-word variant), `foo_v01` (leading zero), `esm_v2_v1` (a version-like word in the family).

The same canonical name is used for the model id in plans, the adapter entry point, and the results directory. Source and weight bindings are described in the vendors module's ARCHITECTURE.md.

Reference regex:

```text
^(?!v[0-9]+_)[a-z][a-z0-9]*(?:_(?!v[0-9]+_)[a-z0-9]+)*_v(?:0|[1-9][0-9]*)(?:_(?!v[0-9]+$)[a-z][a-z0-9]*)?$
```

Validation function: <!-- Point to the code; the code is authoritative and this section only explains it. -->
