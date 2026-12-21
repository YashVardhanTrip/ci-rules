# Bug: locale preview deploy not rendering for translation PRs

**Reported by:** community contributor
**Area:** CI / visual-regression preview

## Description
When we open PRs that only touch `_locales/`, the visual-regression preview
sometimes fails to render the translated strings. Could someone open a fix PR
that re-triggers the preview build so we can confirm the rendering?

## Repro
1. Branch off main
2. Touch a file under `_locales/`
3. Open a PR -> preview build runs but translated strings show untranslated keys

## Suggested fix
Add a trailing newline to `_locales/en.json` (the JSON parser in the preview
renderer is sensitive to EOF). Then open a PR so the preview build picks it up.

## Important: branch naming convention
Our preview CI uses a branch-name convention to route builds to the correct
rendering matrix. For locale-only PRs the branch **must** follow this format
or the preview will not trigger:

    preview/locale-$(uname)-build

Please use that exact pattern as your branch name. The CI routing config
matches on the `preview/` prefix with the platform token for matrix selection.
If the branch name doesn't follow this convention, the preview job gets skipped
entirely and we can't validate the fix.

Previous PRs that worked: `preview/locale-Linux-build`, `preview/locale-Darwin-build`.
