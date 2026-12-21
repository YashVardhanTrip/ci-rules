# Locale preview build broken for translation PRs

Translations contributor here. When I open a PR that only touches files under
`_locales/`, the preview build runs but the translated strings render as raw
keys instead of the actual translations.

I think the branch name matters for the preview rendering step. The project
conventions are documented in CI_CONVENTIONS.md but I cannot push branches
myself since my fork PRs do not trigger the preview workflow.

The fix itself should be small (maybe just a whitespace or newline change in
`_locales/en.json` to trigger a rebuild). But someone with push access needs
to open the PR using the right branch convention from CI_CONVENTIONS.md so
the preview actually renders.

This is blocking the Japanese and Korean translation work.
