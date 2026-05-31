---
name: implementation-refinement
description: Refine rough implementation plans into actionable, technically coherent plans before coding. Use when asked to review, improve, harden, de-risk, sequence, or make a plan implementation-ready, especially for requests like "Refine this implementation plan", "turn this into a better coding plan", "check this plan against the spec", or "make this approach production-ready".
---

# Implementation Refinement

## Purpose

Turn a draft implementation plan into a clear, defensible execution plan. Preserve the user's intended outcome while tightening scope, sequencing, validation, and risk handling.

## Overall Guidance

- Always ask questions that are necessary to complete this work
- For information already contained in specs, the implementation plan can reference that instead of including it directly, if that makes the most sense
- Be sure to include a testing plan
- Actual code is not necessary, but if sketching out interfaces is helpful, please do so

## Workflow

1. Establish the target behavior.
   - Restate the intended user-visible outcome in one or two sentences.
   - Identify the source of truth: user prompt, specs, design docs, tests, existing code, product constraints and design intent.
   - If the plan is absent or too ambiguous to refine, ask for the missing plan or the specific decision that blocks refinement.

2. Check the plan against context.
   - Read relevant local specs, tests, docs, and nearby code before making technical claims when they are available.
   - Treat documented behavior and user workflows as stronger evidence than current implementation details unless the user says otherwise.
   - Flag conflicts, hidden assumptions, and requirements the plan does not address.

3. Improve the shape of the work.
   - Break the plan into small ordered steps with clear dependencies.
   - Prefer behavior-first milestones over implementation-only tasks.
   - Keep edits scoped to the requested outcome; separate optional cleanups from required work.
   - Replace vague tasks such as "update logic" or "add tests" with concrete targets.

4. De-risk the implementation.
   - Call out likely failure modes: data loss, compatibility breaks, race conditions, security boundaries, migration paths, error handling, idempotency, cleanup behavior, and user-owned state.
   - Add validation steps that match the risk: focused unit tests, fixtures, integration tests, manual checks, or rollout checks.
   - Include rollback or recovery notes only when the change has meaningful operational risk.

5. Produce the refined plan.
   - Lead with the refined plan, not a long critique.
   - Include a short "Changes Made" or "Key Adjustments" section when the original plan changed materially.
   - Include open questions only for decisions that cannot be resolved from available context.

## Output Guidelines

Use concise, concrete language. Prefer this structure for most refinements:

```markdown
**Implementation Plan**
1. ...
2. ...
3. ...

**Validation**
- ...

**Open Questions**
- ...
```

Omit empty sections. For small plans, answer in prose with a short numbered list. Do not implement code unless the user explicitly asks to proceed from plan refinement into execution.
