# Study Plan Quality Rubric

Score out of 100. Plans below 80 must be repaired before coding.

| Dimension | Points | Standard |
|---|---:|---|
| Persona fit | 10 | Uses user persona, defaulting to senior full-stack engineer and production delivery depth. |
| Concept coverage | 10 | Each core concept explains what it is, problem solved, boundary, and common mistake. |
| Architecture | 15 | Shows module composition, responsibilities, and boundaries. |
| Data and logic flow | 15 | Explains input, processing, state, output, and feedback loop. |
| Key technical points | 15 | Covers implementation constraints, failure modes, debugging, validation, and tradeoffs. |
| Hands-on practice | 10 | Each Day has a task producing code, config, analysis, or a concrete design decision. |
| Upstream/downstream context | 10 | Includes prerequisites, downstream product impact, production example, and counterexample. |
| Exploration and foresight | 5 | Identifies trends, unstable areas, and useful exploration tasks. |
| Quiz and review | 5 | Questions cover taught concepts and review advice maps weak concepts to next actions. |
| Source reliability | 5 | Uses authoritative sources; browses for fast-moving or high-risk topics. |

Hard failures:
- Quiz mentions a concept not taught in the body.
- The plan is mostly terminology with no architecture or flow.
- No hands-on practice.
- No real scenario or counterexample.
- Content cannot directly or indirectly help production delivery.
- Fast-moving topic lacks current source verification.
- User feedback is copied as lesson text instead of converted into correct content.
- Concepts from different layers are compared as if they are peers.

Repair loop:
1. List missing dimensions and hard failures.
2. Repair specific content, not wording.
3. Rescore.
4. Stop after 4 repair rounds or 2,000,000 plan tokens and ask the user for context or approval to continue.
