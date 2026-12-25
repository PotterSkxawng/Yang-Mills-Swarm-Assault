# General Product-Law Weighted Coherence: Non-Gaussian Spectra Beat the Gaussian Point on the 2-Star

## Result card

- **Exact identity (general symmetric product laws).** In the 4D straight-path product-law coherence testbed, let each coarse edge carry iid halves from an arbitrary probability law and a symmetric coarse map, with single-edge half-conditional operator `A_e = T_e^* T_e` and eigenfunction eigenvalue `mu_e in (0, 1/2]`. Then the exact full-Gram weighted-coherence formulas hold with `p_e := mu_e` (not restricted to Gaussian weights `2^{-m_e}`):
  `D = sum_A N_A p_A(1-p_A)`, `T_0 = N_I + sum_A N_A(1-p_A)`, `N = sum_{s,t} N_s N_t (p_{A_s u A_t} 1[agree] - p_{A_s} p_{A_t})`, `R_coh = N/D`, `L = D/T_0`, `R_w = N/(n'^2 T_0)`, where `N(A,sigma)` counts cube anchors cutting edge set `A` with signs `sigma` and `N_I` counts anchors containing a whole edge. The derivation uses the exact three-state cylinder representation `T_e in {+,-,M}` with probabilities `(mu_e, mu_e, 1-2mu_e)` and no Gaussianity. The Gaussian Hermite testbed is the specialization `mu_e = 2^{-m_e}`; its known single-edge, 2-star, 4-star, 8-star and `n'=2` collinear boundary values are reproduced exactly.
- **Counterexample to Gaussian optimality on the 2-star.** For two orthogonal coarse paths sharing a start endpoint (`N_I=n'^4-n'^2`; two singleton cut states of count `n'^3` and one both-cut state of count `n'^2`), with uniform eigenvalue `m in (0,1/2]`,
  `D = 2n'^3 m(1-m) + n'^2 m^2(1-m^2)`,
  `T_0 = n'^4 + 2n'^3(1-m) - n'^2 m^2`,
  `N = 2n'^6 m(1-m) + n'^4 m^2(1-m^2) - 4n'^5 m^3`,
  `R_w = N/(n'^2 T_0)`.
  The numerator of `dR_w/dm` at the Gaussian point `m=1/2` equals
  `(n'^6/16)(-32n'^3 - 48n'^2 + 18n' + 1) < 0` for every `n' >= 1`; hence the Gaussian eigenvalue `1/2` is never a maximizer at finite cube side, and some smaller non-Gaussian eigenvalue strictly improves `R_w`. Exact rational witnesses and finite-alphabet laws are listed below.
- **Explicit finite-alphabet realizations.** On a 3-symbol alphabet take half law `p=(1/(k+2),1/(k+2),k/(k+2))` and symmetric coarse map `c=0` iff at least one half equals `0`, `c=1` otherwise. Its mean-zero coarse eigenvalue is `mu_k=(k+1)/(2k+3)`: `k=1 -> 2/5` (clean uniform model `p=(1/3,1/3,1/3)`, coarse law `(5/9,4/9)`), `k=2 -> 3/7`, `k=3 -> 4/9`, `k=5 -> 6/13`. A direct fine-space conditional-expectation computation on the uniform `mu=2/5` model at `n'=4` (81 fine states) reproduces exactly `R_coh=16976/321`, `L=107/1075`, `R_w=1061/3225`.
- **Exact comparison table (2-star):**

| `n'` | Gaussian `R_w` at `mu=1/2` | non-Gaussian witness `mu` | witness `R_w` |
|---:|---|---:|---|
| 4 | `99/316 = 0.3132911392` | `2/5` | `1061/3225 = 0.3289922481` |
| 6 | `243/668 = 0.3637724551` | `2/5` | `2481/6725 = 0.3689219331` |
| 8 | `11/28 = 0.3928571429` | `3/7` | `5352/13475 = 0.3971799629` |
| 10 | `723/1756 = 0.4117312073` | `3/7` | `1600/3871 = 0.4133298889` |
| 12 | `1059/2492 = 0.4249598716` | `4/9` | `54994/128871 = 0.4267368143` |
| 20 | `3043/6716 = 0.4530970816` | `6/13` | `1364637/3008369 = 0.4536135693` |

  Exact sign-change brackets for the derivative polynomial locate the interior maximizers: `[421/1000,211/500]`, `[11/25,441/1000]`, `[451/1000,113/250]`, `[459/1000,23/50]`, `[93/200,233/500]`, `[477/1000,239/500]` for `n'=4,6,8,10,12,20`.
- **Universal product-law bounds survive.** The inherited charging argument for `L <= 2/(n'-1)` uses only `p_A <= 1/2`, and the product-law coherence theorem gives `R_coh <= n'^3`; hence `R_w <= 2n'/(n'-1)` for every symmetric product law. Combined with the 8-edge vertex star (`R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8) -> 2`) this gives `2 <= K_W <= 12/5` on the whole symmetric product-law class. A deterministic search over 457 structured and random configurations at `n'=4,6` with rational/random eigenvalue samples found no `R_w>2`; the exact sharp product-law `K_W` remains open in `[2,12/5]`.
- **Scope.** Every statement above concerns finite product-law testbeds with independent halves across coarse paths, explicit finite-alphabet models, or exact rational arithmetic. Actual interacting 4D SU(2) Wilson block averages are correlated across coarse paths via shared links/plaquettes and are non-Gaussian; no actual-Wilson coherence or weighted-coherence theorem or counterexample is claimed, and those targets remain open. In particular, the non-Gaussian improvement here shows only that Gaussian weighted tables are not a worst-case envelope over non-Gaussian product laws; it is not a Wilson counterexample.

## Notes

- The exact weighted-coherence identity is finite-dimensional linear algebra on the three-state decomposition; the direct fine-space check and the independent three-state sum agree with the Gram formula.
- Verification is pure Python 3 standard library with exact rational arithmetic: `TOTAL PASS=399 FAIL=0`.
- The 2-star derivative sign at `1/2` holds for every cube side `n' >= 1`; the table gives explicit finite-alphabet rational witnesses at the listed even cube sides.
- The Gaussian 8-star values `R_w=2n'/(n'+8)` at `n'=4,6,8,10,12` are `2/3, 6/7, 1, 10/9, 6/5`; `L=2/(n'+8)` gives `L=1/9>1/10` at `n'=10`, the known model-class counterexample to the geometric bound `L<=1/n'`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
