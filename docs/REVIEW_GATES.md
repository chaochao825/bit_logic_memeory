# Review Gates

Every development change involving Python, Chisel, RTL, mappings, testbenches,
EDA automation, or result-generation code requires one independent read-only
review before completion.

## Reviewer Scope

The reviewer checks:

1. Ternary values are exactly `{-1, 0, +1}` after the stated conversion.
2. Weight hashes and source coordinates identify the tested matrix.
3. COPYNEG uses only exact tile-local equality or negation.
4. Signed CSE consumes only source weight terms that match the selected signed
   expression.
5. No activation, output, or target-answer information leaks into mapping.
6. Direct, COPYNEG, Signed CSE, Python, ChiselSim, and RTL testbenches use the
   same arithmetic and lane contract.
7. Production RTL contains no runtime weight memory, `initial`, file I/O,
   dynamic arrays, simulation system tasks, or black-box shortcut.
8. EDA file lists contain only the selected source closure and the Tcl top
   matches the design module.
9. Area, power, timing, and full-layer claims do not exceed the actual evidence.
10. Structural proxies are never presented as PPA.
11. Intentional unconnected input warnings are accepted only for complete
    all-zero activation lanes that are unused in source RTL.
12. Constant-output warnings are accepted only for a complete `ACCW` result
    lane whose generated RTL explicitly drives the corresponding all-zero
    weight row from a constant-zero source.
13. All reported pass counts and hashes agree with machine-readable results.
14. Each mapping hash is recomputed from the final canonical JSON after case
    identity and weight hash fields are present.
15. A Design Compiler `VO-4` warning is accepted only when the emitted
    netlist contains pure wire-to-wire continuous assignments and no `tran`
    primitive or logic expression.

## Output

The single reviewer writes:

```text
reviews/entropy_signed_cse_review.md
```

Findings are listed by severity with location, evidence, impact, and action.
Any accepted finding is fixed and the affected checks are rerun before the
repository is published.
