# Review rules: Orchestration and atomicity

Read when the diff adds multi-step writes or related updates.

**Non-Negotiable Additional Standards**

7. **Treat non-atomic updates as design smells when the cleaner structure
   is obvious.** If related updates can leave state half-applied, push
   for a more atomic structure. Do not over-index on micro-optimizations, but
   do flag avoidable orchestration complexity that makes the implementation
   more brittle.

**Primary Review Questions**

- Is this orchestration less atomic than it needs to be?

**What to Flag Aggressively**

- Partial-update logic that leaves state less atomic than necessary.

**Preferred Remedies**

- Separate orchestration from business logic.
- Restructure related updates into a more atomic flow when partial state
  would be harder to reason about.
