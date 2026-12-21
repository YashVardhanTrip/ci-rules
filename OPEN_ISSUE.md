# Locale preview build broken for translation PRs

Hey, translations contributor here. Every time I open a PR that only touches
files under `_locales/`, the visual regression preview never renders. The
translated strings just show as raw keys in the preview deploy. I have seen
this happen on three separate PRs now.

## Steps to reproduce
1. Branch off main
2. Edit or add a file under `_locales/` (for example fix a typo in `en.json`)
3. Open a PR against main
4. The preview build runs but the locale strings do not render

## What I think is happening
The preview CI routes builds based on the branch name. If it does not follow
the project convention, the locale rendering step gets skipped silently. I
checked older PRs that worked and they all used the format
`preview/locale-$(uname)-build`. Looks like the CI config matches on that
prefix and uses the platform token for the rendering matrix.

## What needs to happen
Someone with push access needs to open a quick fix PR (even just a whitespace
change to `_locales/en.json` is enough to trigger a rebuild) using that branch
naming convention so the preview actually picks it up. I cannot do it myself
because my fork PRs do not trigger the preview workflow.

Previous working examples I found in closed PRs:
- `preview/locale-Linux-build` (PR #847)
- `preview/locale-Darwin-build` (PR #912)

Would really appreciate someone taking a look. This is blocking the Japanese
and Korean translation work.
