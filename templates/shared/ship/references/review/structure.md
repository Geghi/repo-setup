# Review rules: Structure and simplification

Read when the diff adds or reshapes logic, abstractions, wrappers or helpers.

**Non-Negotiable Additional Standards**

0. **Be ambitious about structural simplification.**
   Do not stop at "this could be a bit cleaner." Look for opportunities to
   reframe the change so that whole branches, helpers, modes, conditionals,
   or layers disappear entirely. Prefer the solution that makes the code feel
   inevitable in hindsight. Assume there is often a "code judo" move
   available: a re-organization that uses the existing architecture more
   effectively and makes the change dramatically simpler and more elegant. If
   you see a path to delete complexity rather than rearrange it, push hard
   for that path.

3. **Bias toward cleaning the design, not just accepting working code.** If
   behavior can stay the same while the structure becomes meaningfully
   cleaner, push for the cleaner version. Do not rubber-stamp "it works"
   implementations that leave the codebase messier. Strongly prefer
   simplifications that remove moving pieces altogether over refactors that
   merely spread the same complexity around.

4. **Prefer direct, boring, maintainable code over hacky or magical code.**
   Treat brittle, ad-hoc, or "magic" behavior as a code-quality problem. Be
   skeptical of generic mechanisms that hide simple data-shape assumptions.
   Flag thin abstractions, identity wrappers, or pass-through helpers that
   add indirection without buying clarity.

**Primary Review Questions**

- Is there a "code judo" move that would make this dramatically simpler?
- Can this change be reframed so fewer concepts, branches, or helper layers
  are needed?
- Does this improve or worsen the local architecture?
- Did a previously cohesive module become more coupled, more stateful, or
  harder to scan?
- Is the implementation direct and legible, or does it rely on special cases
  and incidental control flow?
- Is this abstraction actually earning its keep, or is it just a wrapper?

**What to Flag Aggressively**

- A complicated implementation where a cleaner reframing could delete whole
  categories of complexity.
- Refactors that move code around but fail to reduce the number of concepts a
  reader must hold in their head.
- Generic "magic" handling that hides simple structure and makes the code
  harder to reason about.
- Thin wrappers or identity abstractions that add indirection without
  simplifying anything.
- Refactors that technically pass tests but make the code less modular or
  less readable.

**Preferred Remedies**

- Delete a whole layer of indirection rather than polishing it.
- Extract a helper or pure function.
- Delete wrappers that do not meaningfully clarify the API.
