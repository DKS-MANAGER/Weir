# 08_Proposed_Model_Derivation — Proposed Model Derivation Framework

## 1. Purpose and Relevance to This Research

If Week 6 Gate = GO, this framework guides the derivation of new models. Models are derived on paper first, then coded. No equation is implemented without a limiting-case check.

## 2. Derivation Workflow

```
Step 1: Derive on paper (with limiting-case checks)
Step 2: Verify dimensions and units
Step 3: Code in MATLAB
Step 4: Run test_limit_cases.m + verify_sv.m
Step 5: Validate against VAMONOS data
Step 6: LOWO blind validation
```

## 3. Model A: Uniform-Head Crest Integration

$$Q_A = \int_{\Gamma_c} q_w(H_u, z_c(s), \mathbf{n}(s), G(s))\,ds$$

**Implementation:** `crest_line.m` discretizes crest; `geometry_aware_closure.m` integrates.

## 4. Model B: Oblique Velocity Decomposition

$$\mathbf{V} = V_n \mathbf{n} + V_t \mathbf{t}$$

**Implementation:** Build on `wols_oblique_model.m`.

## 5. Model C: Lateral-Interaction (Conditional)

Only if A & B fail AND physical evidence exists. Never fit arbitrary functions to data.

## 6. Antigravity AI Safety Rule

Never edit governing equations or physical constants without:
1. Checking units and dimensions.
2. Running `test_limit_cases.m`.
3. Running `verify_sv.m`.
4. Documenting the change in CORRECTION_LOG.md.

## 7. Key Takeaways

- Derive on paper before coding.
- Limiting-case gate required.
- Model C is conditional only.
- Safety rule prevents unchecked modifications.