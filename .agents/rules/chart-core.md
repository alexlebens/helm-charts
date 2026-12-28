# Helm Package Standards

- Always adhere to Helm v2 `Chart.yaml` schema with semantic versioning (`X.Y.Z`) and Renovate annotations above
  `appVersion`.
- Strictly use kebab-case resource kind naming for all template files (e.g. `service-account.yaml`, never
  `config.yaml`).
- Always validate chart modifications locally using `mise run check-chart <name>` (or `mise run helm:build <name>`),
  `mise run check:chart --charts "<name>"`, `mise run check:kubeconform --chart "<name>"`, and
  `mise run check:trivy --chart "<name>"`.
- Always format edited chart YAML/JSON/Markdown files (excluding `templates/`, `prometheus_rules/`, `Chart.lock`, and
  `README.md` per `.prettierignore`) with Prettier (`prettier --write <files>`) and verify with `prettier --check .`
  (via `mise x node@26.15.1 -- prettier ...` in the dev container).
- Load the `helm-package-authoring` skill when authoring, modifying, or testing charts.
- Whenever changing chart versions, inputs, or dependencies, update `charts/<name>/README.md` and sync
  `docs/docs/Helm Charts/<name>.md`.
