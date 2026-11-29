---
name: pull-request
description: Prepare focused GitHub pull requests with tests, risk and rollback information.
---

# Pull Request

Before creating a PR:

1. Check the branch.
2. Check the base branch.
3. Inspect the complete diff.
4. Run ./scripts/verify.sh.
5. Read the independent verifier report.
6. Check for secrets.
7. Check unrelated changes.
8. Classify risk.

PR must contain:

- Summary
- Motivation
- Implementation details
- Tests executed
- Risk classification
- Remaining limitations
- Rollback plan

Never merge.
Never apply auto-merge labels.
Only a human can approve auto-merge eligibility.
