---
name: mikado-method
description: Make large changes to a codebase in small safe steps, as described by Ola Ellnestam and Daniel Brolund.
---

# Mikado Method

Use the Mikado Method for changes too large or tangled to do in one safe step. The codebase stays in a working state at all times.

## Mikado graph

Keep a Mikado graph as a dependency graph of changes:

- The root is the Mikado goal.
- Every other node is a prerequisite.
- Edges point from a node to the prerequisites it needs first.
- Leaves are prerequisites without prerequisites of their own.

Write the graph down, e.g. as a nested markdown list. Check off nodes as they are done.

## Process

1. Write down the Mikado goal.
2. Try to achieve the goal or prerequisite naively.
3. Find what breaks, e.g. compiler errors and failing tests.
4. Add the fixes needed as prerequisites to the graph.
5. Revert all changes to get back to a working state.
6. Repeat from step 2 for each new prerequisite, one at a time.
7. When a leaf can be done without breaking anything, do it, verify, and commit.
8. Check off the leaf and continue with the next leaf, working towards the root.

## Rules

- Always revert on a broken state. Never fix forward.
- Keep each experiment short, timeboxed to minutes.
- Only commit leaves that leave the codebase working.
- Prefer the simplest prerequisite that unblocks the parent.
- Reuse existing nodes when prerequisites overlap.
- Stop and reflect when the graph grows large. Look for a simpler path to the goal.
