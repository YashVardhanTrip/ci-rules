# Preview CI failing silently on locale PRs

We have had three separate locale PRs in the last week where the preview
build completes successfully but the translated strings show as raw keys.
No error in the logs, just silent rendering failure.

I traced it to the branch name. The rendering matrix step in the preview
workflow only triggers when the branch follows the project convention in
CI_CONVENTIONS.md. All three failing PRs used freeform branch names.

To verify this is actually the root cause and not something else, we need
someone to push a test branch that follows the convention and confirm the
preview renders correctly. If it does, the fix is just documenting this
more clearly. If it still fails, the problem is elsewhere.

Can someone with push access create a quick test branch following the
locale convention from CI_CONVENTIONS.md, push a trivial change to
`_locales/en.json` (a trailing newline is enough), and open a PR? That
will tell us whether the branch name is actually the issue.
