---
name: reframe
description: "Teach the expert words for what the operator is building, borrow terms and patterns from neighboring fields that solved the same problem, then rewrite their requirements with them. Use for a reframe request or during Phase 1 clarification."
disable-model-invocation: false
---

# Reframe

Teach the operator the expert technical vocabulary for what they are building. Start from their own files, code, and problem descriptions, not generic summaries.

Use this when:
- Requirements are ambiguous or described using colloquial/casual terms.
- Exploring domain modeling (`principle-model-the-domain`) during **Phase 1 (Clarification & Planning)** of `dstack-mode`.
- Preparing for or complementing a `grill` interview session.

## Steps

1. **Disambiguate the problem space**:
   If the operator's description could refer to more than one problem or architecture:
   - List the 2 or 3 distinct problem shapes it could be.
   - For each, provide the single canonical term naming it and the distinguishing invariant or signal that differentiates it from the others.
   - Propose the most likely interpretation and state your rationale.

2. **Teach expert vocabulary**:
   Provide 8 to 12 canonical engineering terms, ranked by how much each would change what gets designed and built.
   For each term, state:
   - The term and its definition in one plain sentence.
   - The exact part of the user's requirement it names.
   - One real production project, paper, standard, or system that implements it that way (with verified reference).
   - What concrete capability or contract it enables the operator to ask an agent for.

3. **Borrow patterns from neighboring fields**:
   Identify 2 or 3 neighboring technical fields (e.g., distributed systems, compiler design, database write-ahead logging, operating system kernels, statecharts) that solved the same shape of problem under different names.
   For each:
   - What concept or invariant carries over.
   - Where the analogy breaks down.
   - Which terms from that field sharpen the architecture.

4. **Identify blind spots**:
   Name critical considerations the operator did not mention (edge cases, failure modes, data lifecycle, idempotency requirements) that their current phrasing conceals.

5. **Rewrite the specification**:
   Rewrite the original requirement into a concise, rigorous technical specification using the newly established expert vocabulary.

Ensure all terminology and citations are grounded in verified engineering practices. No marketing padding or buzzwords (`unslop`).
