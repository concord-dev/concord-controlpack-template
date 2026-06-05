# concord-controlpack-template

GitHub template for a Concord control pack. Use this as the starting point
for publishing a control pack to ghcr.io/concord-controls/&lt;framework&gt;.

## Usage

1. Click **Use this template** on GitHub, name your repo `concord-controlpack-<framework>`.
2. Edit `pack.yaml` — set the framework id, version, control list, and
   `evidence_sources` (semver constraints per plugin source).
3. Add controls under `controls/`, policies under `policies/`,
   fixtures under `tests/fixtures/`.
4. Push a tag (`v0.1.0`); the release workflow packs the tree into a
   `.tar.gz`, signs it, and pushes the OCI artifact.

## Layout

```
pack.yaml              # metadata + control list + evidence_sources
controls/              # per-control YAML
policies/              # Rego policies
tests/fixtures/        # fixture inputs for offline test runs
.github/workflows/release.yml
```
