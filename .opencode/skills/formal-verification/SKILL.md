---
name: formal-verification
description: Formal verification for the founder-call qualification wizard. Use before changing the wizard's step transitions, answer state, or final-step gate in app/[lang]/free-tools/_components/founder-call-form/.
---

# Founder-call wizard formal verification

## The promise

The wizard must never show its final step until every choice step has a valid answer. A choice answered as `other` must also have non-blank `other` text. Breaking this promise shows a summary built from missing answers and lets a visitor skip qualification.

The check explores sequences of `choose`, `other`, `next`, and `back` on the real `useMultistepForm` hook. It is a property test, not a hand model. The hook runs in jsdom with fake timers so the 260 ms animation gate is cleared after each action.

## Coverage

- Property: `share/tests/property/components/founder-call-wizard.test.tsx`
- Code covered: `app/[lang]/free-tools/_components/founder-call-form/use-multistep-form.ts` (state `step`, `answers`, `otherTexts`, `canAdvance`, `goTo`, `next`, `back`, `choose`, `setOtherText`; the advance guard lives in `next` as `if (canAdvance) goTo(1)`) and `app/[lang]/free-tools/_components/founder-call-form/constants.ts` (`CHOICE_STEPS`, `CHOICE_STEP_COUNT`, `FINAL_STEP_INDEX`, `OTHER_VALUE`).
- Sync commit: 1ab3d742068a7e1b4df1cde80d1cf1282e95c191

## Run

```bash
pnpm test:property -- founder-call-wizard
```

A run takes about two seconds. It uses vitest 4.1.11, fast-check 4.10.2 and @testing-library/react 16.3.2, all already in the repo. No extra tool needs installing. The test file uses relative imports because this property suite maps `@` to `share/`, not the repo root.

## Bounds and assumptions

- `numRuns` is 200 and action sequences have at most 60 actions. The check covers those generated sequences, not every possible UI interaction.
- Generated `choose` values come from the real `CHOICE_STEPS` option values. `other` text is any string, including blank strings.
- Each action is followed by advancing fake timers 300 ms, so `isAnimating` is false before the next action. The animation gate itself is not under test.
- `next-turnstile`, Resend, Arcjet and dictionary loading are out of scope. Only the client wizard state machine is verified.
- The TLA+ files in this directory (`FinalStepRequiresAllAnswered.tla` and `.cfg`) are an earlier draft. No TLA+ checker is installed in this environment, so they are retained but not used by this skill. Do not treat them as the check.

## Proof that the check can fail

With `if (canAdvance) goTo(1)` in `next` replaced by an ungated `goTo(1)`, the property failed with `step 4 while choice 0 has value undefined and otherText undefined`. After restoring the guard, the property passed. Keep this counterexample in mind when reading a new failure.

## Reading a failure

A failure prints the exact `step`, choice index, answer value and otherText that violated the promise. Decide which case applies.

- If the printed state is reachable through real UI actions, that is a product bug. Report it with the counterexample. Do not change this test or the property to make it pass.
- If the state cannot be produced by the UI, the generator is producing an action the wizard cannot emit. Fix the generator so it stays true to the code, then rerun.

## Keeping the verification in sync

When you change either covered file, run the command above before you finish the change. If the check still describes the code and passes, move the sync commit above to the new commit. If the change alters how a step can advance or how an answer is stored, the property may need a new case. Update the property, prove it still fails on a broken variant, and record the new commit. Do not move the sync commit without running the check.

After a merge or refactor that touched the covered code without running this skill, use `/maintain-formal-verification-skill` to bring the verification back in line.
