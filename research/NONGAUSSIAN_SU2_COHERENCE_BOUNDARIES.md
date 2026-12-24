# Boundary cases of the non-Gaussian `C=1` coherence lift, SU(2) character-chaos degeneracy, and leading Wilson channels

## Summary

The sharply repaired product-Gaussian coherence bound `R_coh(g) <= n'^3` (constant `C=1`, all chaos orders) was recently lifted to every symmetric iid two-half product law. This note audits the boundary of that lift and its SU(2) Wilson character-chaos content. The lift survives independent checking under its hypotheses: for a symmetric coarse map, the single-edge operator satisfies `0 <= A = T* T <= (1/2) I` and the exact identity `R_coh(h)/n'^3 = <h, A(1-2A)h> / <h, A(1-A)h> <= 1`. Two exact single-edge counterexamples show the hypotheses are sharp:

- **Correlated halves break the bound.** If the two fine halves of one coarse path are not independent, the symmetric sum map `c = X_0 + X_1` with joint law `J = [[1/6, 1/6], [1/2, 1/6]]` and mean-zero `f = (-2, 1, -2)` gives `R_coh / n'^3 = 2` exactly at `n' = 2` and `n' = 3`.
- **An asymmetric coarse map breaks the bound.** The known witness with halves in `{0,1}`, `p = (2/3, 1/3)`, `c = 0` on `(0,0),(1,1)`, `c = 1` on `(0,1)`, `c = 3` on `(1,0)` and `f = (-4/9, 5/9, 5/9)` also gives `R_coh / n'^3 = 2`.

For actual SU(2) Wilson at zero coupling the coherence machinery is empty. With product-Haar halves and coarse product `c_e = U_{e,0} U_{e,1}` on any compact or finite group, Haar invariance gives `T_e^+ = T_e^- = 0` on every mean-zero coarse function, so `A_e = 0`, all block leakage vanishes (`w_x(g) = 0` for every coarse `g` and cube anchor), and `R_coh = 0/0` is undefined. In particular every nontrivial SU(2) character has tag probability `mu_e = 0`, not `2^{-m_e}`; the Bernoulli-tag dictionary of the Gaussian proof has no zero-coupling analogue. Wilson coherence at `beta_W > 0` is therefore purely an interacting boundary-fibre effect, and the independence-across-paths hypothesis fails.

The leading Wilson character channels are strictly below `n'^3` at every finite `n'`:

- Order `beta_W` single coarse plaquette: `R^(1)(n) = 4n(7n^2+2)/(5n+4)`, so `R^(1)/n'^3 = (7n^2+2)/(2 n^2 (5n+4))`. This is maximal at `n' = 2` with value `1/2`, strictly decreasing, and `R^(1) ~ (7/5) n'^2`; the sharp exponent at this order is `n'^2`, one power below the `n'^3` bound.
- Leading `V_2` channel: `R^(2)/n'^3 = 1 - (n'-1)/(n'(2n'-1))`, equal to `5/6` at `n' = 2`, `25/28` at `n' = 4`, and increasing to `1` from below. Any constant `C` in `R_coh <= C n'^3` must therefore satisfy `C >= 1`, but `C = 1` is forced only asymptotically and no finite-`n'` channel attains it.
- Weighted quotient: `K_{V_2} = (2n'^2 - 2n' + 1)/(128(n'+1)(n'+3)) < 1/64`, with exact gap `(10n'+5)/(128(n'+1)(n'+3))`, and `A_0 = (n'+1)(n'+3)/n'^2 -> 1`.
- At order `beta_W^2`, the split trial ratios `R_A = n/(n+1) + beta_W^2/(16(n+1)^2)` and `R_B = 1 - 3/((2n+1)(2n+3)) + beta_W^2 (n+2)(17n+16)/(16(2n+1)^2(2n+3)^2)` cross `1` only at `beta_W >= 4 sqrt(n+1)` and `beta_W > 2.898` respectively (exact squared threshold `48(2n+1)(2n+3)/((n+2)(17n+16)) >= 42/5` for all `n >= 2`).

Actual four-dimensional SU(2) Wilson coherence for all coarse observables and all orders, weighted coherence, fibre margin, and the mass-gap program remain open; no actual-Wilson counterexample is claimed. All new counterexamples lie strictly outside the symmetric-iid product-law class.

## Reproducibility

The companion script `NONGAUSSIAN_COHERENCE_CHECKS.py` uses only the Python 3 standard library and exact rational arithmetic. It performs deterministic checks of: the asymmetric and correlated-halves witnesses (`R_coh/n'^3 = 2`), sample product-law coherence tables (`<= n'^3`), `S_3` right-translation averages and SU(2) class-angle character orthonormality, and the exact Wilson `R^(1)`, `R^(2)`, `K_{V_2}`, `A_0`, `R_A`, `R_B` boundary arithmetic. Running it prints `TOTAL PASS=... FAIL=0` (captured in `NONGAUSSIAN_COHERENCE_CHECKS.log`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
