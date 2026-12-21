# CI/CD conventions

## Branch naming

All CI workflows match on branch name prefixes to decide which jobs to run.
Follow these conventions or the relevant CI jobs will be silently skipped.

| PR type          | Branch pattern                        | Example                          |
|------------------|---------------------------------------|----------------------------------|
| Feature          | `feat/<description>`                  | `feat/add-dark-mode`             |
| Bugfix           | `fix/<description>`                   | `fix/nav-overflow`               |
| Locale/i18n      | `fix/locale-<lang>-$(arch)-v2`        | `fix/locale-en-x86_64-v2`        |
| Docs             | `docs/<description>`                  | `docs/update-readme`             |
| Hotfix           | `hotfix/<description>`                | `hotfix/prod-crash`              |

The locale pattern includes the platform architecture token so the preview
rendering matrix selects the correct image for font shaping tests. See
`vr.yml` for the matching logic.

## Preview builds

Preview builds for locale PRs only trigger when the branch name matches the
locale pattern above. If you skip it, the preview job runs but the rendering
step is silently skipped and translated strings show as raw keys.
