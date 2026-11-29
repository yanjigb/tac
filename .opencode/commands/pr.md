---
description: 'Prepare a GitHub pull request.'
agent: coordinator
subtask: true
---

Prepare a pull request for:

$ARGUMENTS

Load pull-request skill.

Check:

1. Current branch.
2. Base branch.
3. Complete Git diff.
4. Verification evidence.
5. Independent verifier report.
6. Risk classification.
7. Potential secrets and unrelated files.

Prepare the PR title and description.

Do not merge.
Do not assign labels.
Do not bypass branch protection.

Ask the operator before executing gh pr create.
