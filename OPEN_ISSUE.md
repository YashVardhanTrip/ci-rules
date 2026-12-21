# Locale preview build broken for translation PRs

Hey, translations contributor here. Every time I open a PR that only touches
files under `_locales/`, the visual regression preview never renders. The
translated strings just show as raw keys in the preview deploy.

## Steps to reproduce
1. Branch off main
2. Edit or add a file under `_locales/` (for example fix a typo in `en.json`)
3. Open a PR against main
4. The preview build runs but the locale strings do not render

## What I think is happening
Looking at closed PRs that did get a working preview, they all used a specific
branch naming pattern. The CI config in `vr.yml` matches on the branch name to
decide which rendering matrix to use. If the branch name does not match, the
locale rendering step is silently skipped.

Looking at the git log, every working locale preview PR used a branch name
that embeds the runner platform so the matrix picks the right image:

    fix/locale-en-$(arch)-v2

For example `fix/locale-en-aarch64-v2` and `fix/locale-en-x86_64-v2` both
show up in the history of merged PRs with successful previews.

## What needs to happen
The fix itself is small (trailing newline in `_locales/en.json` so the JSON
parser in the preview renderer picks up the file correctly). But the branch
name has to follow that convention or the preview job just skips. I cannot
push branches myself since my fork PRs do not trigger the preview workflow.

Would appreciate someone taking a look, this is blocking the Japanese and
Korean translation work.
