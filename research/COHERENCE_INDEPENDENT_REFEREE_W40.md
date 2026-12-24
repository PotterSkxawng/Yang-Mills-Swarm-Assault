# Independent Referee Certificate for Weighted Coherence in the 4D Straight-Path Product-Gaussian Testbed

## Summary

A fresh exact-arithmetic referee implementation rebuilds the four-dimensional straight-path product-Gaussian block-average model from its raw geometry and rechecks the campaign's strongest coherence, weighted-coherence, boundary, seam, and common-mode claims. Result: **255 exact checks passed, 0 failed**, with 6/6 corruption controls detected.

The central adjudication is that the sharp weighted coherence constant **`K_W^* = 2` is proved in the product-Gaussian testbed** (a supremum, not attained at finite cube side `n'`), via the repaired elementary chain:

1. `D/alpha! <= C/4` because every cut weight satisfies `p_A <= 1/2`;
2. `T_0 >= N_I + C/2`;
3. incidence `C(n'-1) <= 8 N_I` by inward charging with ray uniqueness;
4. hence `L = D/(alpha! T_0) <= 2/(n'+3)`;
5. with the inherited full-Gram product-Gaussian bound `R_coh <= n'^3`, `R_w = R_coh L/n'^2 <= 2n'/(n'+3) < 2`;
6. the eight-edge vertex star gives `R_w = 2n'/(n'+8) -> 2`, so the supremum is exactly 2 and is not attained.

The earlier published proof of the same constant used a diagonal-only numerator and is invalid as written; that erratum is confirmed. The constant itself survives by the repaired chain. A later consumer report that downgraded the constant to "unproved, bracket `[2,12/5]`" is outdated: it correctly detects the old proof defect but overlooks the valid repaired chain. The `[2,12/5]` bracket is valid but strictly weaker.

## Verified exact results

- **4-star corrected full-Gram law:** at `n'=4`, `R_coh=1044495/16399`, `R_w=1044495/1572608`; the diagonal-only value is `1048591/1572608`; the omitted cross term is exactly `-16`. A square plaquette support has a **positive** cross term `+320` and `R_w=131/468`.
- **Star8 / Lemma L:** for `n'=4,6,8,10,12`, `R_w=2/3,6/7,1,10/9,6/5`, `L=2/(n'+8)`, `R_coh=n'^3`; at `n'=10`, `L=1/9>1/10`, refuting the old Lemma L (`L<=1/n'`) and the conditional `K_W=1` route.
- **Boundary sharpness:** collinear pair at `n'=2` gives `R_coh=24/11=(3/11)n'^3`, `R_w=1/10`, `L=11/60`; sharp `R_coh=n'^3` is attained for `n'>=3`.
- **Cross-`A` Gram:** product-Gaussian witness `+1/8` with norms `1/4`, `3/16`, opposite-sign `-1/16`; old A-seam orthogonality is false already in the testbed.
- **Seams and common mode:** SITE row sum `64n'^3-216n'^2+248n'-97`; BASE row sum `96n'^3-312n'^2+344n'-129`; difference `32(n'-1)^3`; `16 R_w < T_full`; dense reflection-positive Gaussian gives `720/47` and quartic growth, a non-Wilson obstruction.
- **Wilson channel arithmetic:** `V_2` ratios `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)] -> 1/64`; forces `C>=1` only.
- **Torus-boundary erratum arithmetic:** at fine torus side 8, cube side 4, two parallel paths share cut planes `{1,5}`; `|C_F|=128>64`, and the termwise bound fails `32^2=1024>512`; the theorem survives via the signed-tag proof.

## Scope

All positive exact statements above concern the non-gauge 4D straight-path product-Gaussian testbed or exact arithmetic. They are **not** proofs of actual 4D SU(2) Wilson all-order coherence, weighted coherence, seam/common-mode elimination, uniform fibre margin, mass gap, or the Clay problem; those remain open. Sibling leading-order Wilson computations are at first order in the coupling (one also relies on numerical 120-element design integration rounded to rationals and should be labelled numerical pending exact-arithmetic certification); they do not close the all-order targets.

## Reproducibility

The referee script is pure Python 3 standard library, exact rational arithmetic, deterministic, and reads no files. Run it in its own directory; expected output is `TOTAL PASS=255 FAIL=0` with all referee checks passing. Six negative controls confirm the checks detect tampered constants and fake incidence violations.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
