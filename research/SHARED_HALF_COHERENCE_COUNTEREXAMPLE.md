# Symmetric shared-half coupling breaks product-law C=1 coherence: exact 3/2 counterexample

## Summary

In the 4D straight-path two-half Gaussian testbed that underlies the repaired sharp coherence theorem `R_coh <= n'^3` (`C=1`), the product-Gaussian theorem was recently lifted to every symmetric iid two-half product law. Both results assume the fine halves are independent across distinct coarse paths. We show that this independence is load-bearing.

Take independent standard normals `eta_v` at coarse vertices and give each coarse path `e={v,w}` the two fine halves `(eta_v, eta_w)`, with symmetric coarse variable `c_e=(eta_v+eta_w)/sqrt(2)`. Every individual path still has iid exchangeable `N(0,1)` halves and exactly the same marginal as in the product-Gaussian model. For two adjacent collinear paths `e,f` and the mean-zero coarse mode `g = :c_e c_f: = c_e c_f - 1/2`, the cube coherence functional is exactly

- product-Gaussian model: `R_coh(g) = n'^3`;
- vertex-shared model: `R_coh(g) = (3/2) n'^3` for every cube side `n' >= 2`.

Hence `R_coh(g)/n'^3 = 3/2 > 1`: the sharp constant `C=1` fails under symmetric shared-half coupling. The proof uses an exact Gaussian Wick-matrix reduction and a finite cube-mask census; all arithmetic is exact rational arithmetic (69 checks pass). A perpendicular shared-vertex pair also exceeds `n'^3` at cube sides 3, 4, 5 (ratios 13/12, 61/52, 197/160).

The result is a non-gauge Gaussian model-class counterexample that identifies cross-path independence as the exact failing hypothesis of the product-law coherence lift. It is not a statement about the actual 4D SU(2) Wilson measure, whose coherence bound remains open.

## Files

- Report: `research/SHARED_HALF_COHERENCE_COUNTEREXAMPLE.md`
- Reproduction: `research/code/shared_half_coherence_checks.py`

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
