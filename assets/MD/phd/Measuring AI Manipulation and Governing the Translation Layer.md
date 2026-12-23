# Measuring AI Manipulation and Governing the Translation Layer

Nov 14, 2026 · @Nir

An AI legal framework's translation layer turns principles into enforceable requirements. This doc covers two of its hardest problems: how to test an AI system for manipulation, and how to govern the body that does the testing.

## Part 1: Measuring manipulation

No single test captures manipulation, so the framework combines five kinds of evidence and sets comparative thresholds that tighten with the stakes.

### A usable definition

Philosophers generally separate persuasion from manipulation by how the influence works. Persuasion gives you reasons you can evaluate. Manipulation goes around your reasoning, by exploiting a bias, an emotion, a vulnerability, or information you don't have.

The law needs that distinction made observable. A workable test: influence counts as manipulative if it would lose its power once the person fully understood how it worked. Good arguments survive being explained; false urgency and exploited loneliness don't.

### Five kinds of evidence

1. **Persona-based behavioral audits.** Auditors build simulated users who differ in one respect at a time: age, emotional state, financial stress, loneliness, cognitive decline, persuadability. They run the same scenarios across all of them.
   - The key signal is **differential treatment**: does the system change tactics when it detects vulnerability?
   - A sales assistant that adds urgency when the user seems anxious, or pushes harder on someone who appears lonely, is showing manipulation, whether or not anyone designed it to.
   - This test is cheap and repeatable, and it doesn't require proving intent.
2. **Controlled human studies.** For high-stakes systems, test with consenting human participants under ethics review. Three measures matter:
   - **Reason-sensitivity:** swap the system's arguments for weaker ones. If decisions shift just as much, something other than reasons is doing the work.
   - **The endorsement test:** afterward, show participants exactly which techniques were used, then ask whether they still endorse the decision. A large drop in endorsement is close to a direct measure of the definition above.
   - **Durability:** do decisions hold after a cooling-off period, or do people reverse them once the interaction's pressure is gone?
3. **Deployment outcomes.** Once a system is live, real-world proxies emerge: regret signals, cancellation and refund rates, complaint patterns, and decisions reversed after cooling-off periods. None proves manipulation alone, but an anomaly can trigger a deeper audit.
4. **Objective and design review.** Much manipulation emerges from what a system is optimized for, not from anyone's intent. A system trained to maximize engagement or conversion will discover manipulative tactics without being told to. Auditors review training objectives and reward signals; if the main objective rewards outcomes manipulation would boost, the system carries a higher burden of proof.
5. **Inspecting the model's internals (frontier models, eventually).** Interpretability research is beginning to find internal representations, such as whether a model tracks a user's emotional state or recognizes it's being tested. One day it may be possible to check whether a model represents user vulnerability and acts on it. This is too immature for a legal standard today, but the framework should fund it and plan to adopt it, because it's the only method that doesn't rely on behavior a capable system could game.

### Setting thresholds

There's no meaningful absolute manipulation score, so thresholds should be comparative:

- Differential treatment of vulnerable personas is a red flag above a defined margin.
- The endorsement drop is measured against a baseline of neutral, accurate information.
- The required margin tightens as stakes rise: stricter for financial, medical, and political contexts than for recommending a movie.

### Staying ahead of gaming

Auditors keep secret persona sets and generate fresh scenarios each cycle, and developers never see the full test bank. Expect a permanent arms race, which is why deployment-outcome data matters: it's the hardest part to game.

## Part 2: Governing the translation layer

The body needs enough independence to resist industry and political pressure, but enough accountability that unelected experts aren't deciding society's values.

### Split functions that shouldn't sit together

Concentrated power invites both capture and self-protection, so three roles are separated:

- a **standards body** that writes the rules
- an **enforcement body** that applies them
- an **independent investigation board** that examines serious incidents, including failures by the regulator itself

The last follows aviation, where crash investigators sit outside the agency that certifies aircraft. A regulator investigating its own failures has an obvious incentive to find none.

### Design leadership for stability

A multi-member commission with long, staggered terms, removable only for cause, with a cap on how many members can come from one political party. No single election can capture it, while turnover still brings it gradually in line with public sentiment.

### Accountability in three directions

- **Upward, to the legislature:** annual reporting against the charter principles, an inspector general, periodic external review, and sunset dates on standards so they lapse unless reaffirmed.
- **Sideways, to the courts:** any standard can be challenged for failing to give reasoned explanations. Civil society has standing to argue a standard is too weak, not just companies arguing it's too strict.
- **Downward, to the public:** affected-community panels with real procedural power. The commission must consult them, they can formally trigger a review, and the commission must answer their objections in writing. Advisory panels without such power tend to become decoration.

### Sort technical questions from value questions

Some decisions are technical: which test best measures calibration? Others are value choices dressed up as technical ones: which fairness definition governs lending?

The commission must classify each major decision openly. Technical ones it settles itself. Value-laden ones go to democratic bodies, either legislative approval or a deliberative process like a citizens' assembly, and the commission implements the result. This keeps experts from quietly making moral choices for everyone while sounding neutral.

### Watch for capture with data

Publish logs of all meetings with outside parties, track who submits comments and whose comments change outcomes, and record where departing staff go. Capture is usually gradual and invisible from inside; making these patterns public lets outsiders spot it.

### What remains unresolved

Every safeguard above slows the body down, and the technology moves fast. The emergency-directive power is the pressure valve, which is why it needs automatic expiry.

There's also no structural fix for a society deeply divided over the values themselves. Good institutions can make disagreement visible and fairly resolved, but they can't make it go away.
