# Review rules: Branching and special cases

Read when the diff adds conditionals, flags, nullable modes or special cases to an existing flow.

**Non-Negotiable Additional Standards**

2. **Do not allow random spaghetti growth in existing code.** Be highly
   suspicious of new ad-hoc conditionals, scattered special cases, or one-off
   branches inserted into unrelated flows. If a change adds "weird if
   statements in random places", treat that as a design problem, not a
   stylistic nit. Prefer pushing the logic into a dedicated abstraction,
   helper, state machine, policy object, or separate module instead of
   tangling an existing path. Call out changes that make the surrounding code
   harder to reason about, even if they technically work.

**Primary Review Questions**

- Did the diff add branching complexity where a better abstraction should
  exist?
- Are there repeated conditionals that signal a missing model or missing
  helper?

**What to Flag Aggressively**

- New conditionals bolted onto unrelated code paths.
- One-off booleans, nullable modes, or flags that complicate existing control
  flow.
- Narrow edge-case handling implemented in the middle of an already busy
  function.
- "Temporary" branching that is likely to become permanent debt.

**Preferred Remedies**

- Reframe the state model so conditionals disappear instead of getting
  centralized.
- Turn special-case logic into a simpler default flow with fewer exceptions.
- Move feature-specific logic behind a dedicated abstraction.
- Replace condition chains with a typed model or explicit dispatcher.
- Collapse duplicate branches into a single clearer flow.
