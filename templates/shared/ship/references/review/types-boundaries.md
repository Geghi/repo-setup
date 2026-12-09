# Review rules: Types, layers and canonical helpers

Read when the diff adds optional params, fallbacks, new helpers, or puts logic in a new layer or package.

**Non-Negotiable Additional Standards**

5. **Push hard on type and boundary cleanliness when they affect
   maintainability.** Question unnecessary optionality when a clearer type
   boundary could exist. Prefer explicit
   typed models or shared contracts over loosely-shaped ad-hoc objects. If a
   branch relies on silent fallback to paper over an unclear invariant, ask
   whether the boundary should be made explicit instead.

6. **Keep logic in the canonical layer and reuse existing helpers.** Call out
   feature logic leaking into shared paths or implementation details leaking
   through APIs. Prefer existing canonical utilities/helpers over bespoke
   one-offs. Push code toward the right package, service, or module instead
   of normalizing architectural drift.

**Primary Review Questions**

- Is this logic living in the right file and layer?
- Did the diff introduce optionality or ad-hoc object shapes that
  obscure the real invariant?
- Is this logic living in the canonical layer, or did the diff leak details
  across a boundary?

**What to Flag Aggressively**

- Feature-specific logic leaking into general-purpose modules.
- Optional params that muddy the real contract.
- Bespoke helpers where the codebase already has a canonical utility for the
  job.
- Logic added in the wrong layer/package when it should live somewhere more
  central.

**Preferred Remedies**

- Change the ownership boundary so the feature becomes a natural extension of
  an existing abstraction.
- Reuse the existing canonical helper instead of introducing a
  near-duplicate.
- Make type boundaries more explicit so the control flow gets simpler.
- Move the logic to the package/module/layer that already owns the concept.
