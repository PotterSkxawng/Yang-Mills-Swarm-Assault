# All-time partial-twist gap blindness and exact hyperplane-envelope reconstruction

**Public report - principal theme.** In a finite-volume reflection-positive centre-graded transfer operator with centre group `Z_2^3`, the full infinite-time table of twisted ratios on a subset `S` of centre twists has an exact sector-gap interpretation: each measured single twist `k in S` determines precisely the minimum flux-sector ground gap over its four-element affine hyperplane `H_k = {e : k.e = 1}`, together with the total bottom multiplicity of that minimum. For every proper subset `S` of the seven nonzero twists, there exist explicit rational finite-rank reflection-positive centre-graded block operators with identical entire infinite-time measured twist tables, all seven twists strictly positive, all sector traces strictly positive and strict zero-flux dominance at every integer time `T >= 1`, yet with different individual flux-sector gaps and reversed strict gap ordering. Thus all seven twists are necessary and sufficient to identify individual flux-sector gaps from full-time twisted-ratio data in the finite-volume reflection-positive class. All statements are exact finite-volume algebra or explicit finite-dimensional block counterexamples; no actual 4D SU(2) Wilson principal-box value, sector-resolved convergence, or continuum statement is claimed.

## 1. Setting and exact dictionary

Let `K = Z_2^3` with dot product `k.e` and characters `chi_e(k) = (-1)^{k.e}`. Let `R = direct_sum_{e in K} R_e` be a finite-volume reflection-positive centre-graded transfer operator: self-adjoint, positive, trace-class (or finite-rank), spectrum in `[0,1]`, simple Perron eigenvalue `1` in the neutral sector `H_0`, no other eigenvalue equal to `1`. The commuting centre twists are `C_k = sum_e chi_e(k) Pi_e`. For integer `T >= 1` define

`Z_e(T) = Tr_{H_e}(R_e^T)`, `Z(T) = sum_e Z_e(T)`, `p_e(T) = Z_e(T)/Z(T)`,
`r_k(T) = sum_e chi_e(k) p_e(T)`, `X_T = log Z(T)`, `z_T = Z_0(T)-1`.

For `e != 0`, let `mu_e` be the top eigenvalue of `R_e` (`0 <= mu_e < 1`), `m_e >= 1` its multiplicity when `mu_e > 0`, and `E_{e,0} = -log mu_e in (0, infinity]` the ground gap. The Walsh identities are exact:

`p_e(T) = (1/8) sum_{k in K} chi_e(k) r_k(T)`, `p_0(T) = (1/8)(1 + sum_{k != 0} r_k(T))`,
`d_k(T) := 1 - r_k(T) = 2 sum_{e in H_k} p_e(T)` for `k != 0`, where `H_k = {e : k.e=1}` has four elements, none equal to `0`.

Since `1` is simple in `H_0`, `Z_0(T) = 1 + o(1)` and every nonzero sector trace is `O(mu_e^T) -> 0`; hence `Z(T) -> 1`.

## 2. Hyperplane-envelope reconstruction theorem

**Theorem 1.** Fix nonempty `S subsetneq {1,...,7}`, `k in S`, and let `d_k(T)=1-r_k(T)=2 sum_{e in H_k} Z_e(T)/Z(T)`.

1. If `R_e=0` for every `e in H_k`, then `d_k(T)=0` for all `T>=1`; set `E^(k)=+infinity`, `m^(k)=0`.
2. Otherwise put `mu_k := max_{e in H_k} mu_e in (0,1)`, `E^(k) := -log mu_k = min_{e in H_k} E_{e,0}`, and `m^(k) := sum_{e in H_k : mu_e=mu_k} m_e >= 1`. Then
   `E^(k) = lim_{T->infinity} -(1/T) log d_k(T)`,
   `m^(k) = lim_{T->infinity} (1/2) d_k(T) exp(T E^(k)) > 0`.
3. Thus the full infinite-time sequence `(r_k(T))_{T>=1}` determines `(E^(k), m^(k))` exactly for every measured twist `k in S`.

**Proof.** For each of the four sectors in `H_k`, write `Z_e(T)=m_e mu_e^T + O(mu_{e,2}^{T-1})` by trace-class tail (terms with `mu_e < mu_k` decay exponentially faster; zero blocks contribute nothing). Uniformly over the finite hyperplane, `sum_{e in H_k} Z_e(T) = m^(k) mu_k^T (1+o(1))`. Since `Z(T)->1`, `d_k(T)=2 m^(k) mu_k^T (1+o(1))`. Taking `-(1/T)log` gives `E^(k)`; multiplying by `(1/2)mu_k^{-T}` gives `m^(k)`. `square`

The theorem is the partial-twist all-time analogue of full-seven-twist identifiability: with all seven twists, Walsh inversion yields every `p_e(T)` and every individual `E_{e,0}`; with a single twist, only the lower gap envelope on its hyperplane and its total multiplicity are visible.

## 3. Sharp all-time partial-twist blindness

**Theorem 2.** Fix any proper `S subsetneq {1,...,7}` and choose `m in {1,...,7} \ S` (a missing nonzero twist). Fix rationals `0 < eps < mu < nu < 1` with `2 mu < 1` and `8 mu < 1 + nu` (for example `eps=1/10000`, `mu=1/100`, `nu=1/2`). Define three finite-rank diagonal block operators `A`, `B_+`, `B_-` on `H = direct_sum_{e in Z_2^3} H_e` by eigenvalue multisets in each sector `e`, with `chi_m(e)=(-1)^{m.e}`:

- `A`: sector `0`: `{1, nu, mu, eps}`; every nonzero sector: `{mu, eps}`.
- `B_+`: sector `0`: `{1, nu, mu, mu, eps}`; every nonzero sector: `mu` with multiplicity `1+chi_m(e)` and one `eps`.
- `B_-`: sector `0`: `{1, nu, eps}`; every nonzero sector: `mu` with multiplicity `1-chi_m(e)` and one `eps`.

Each operator is finite-rank self-adjoint positive, spectrum in `[0,1]`, with simple Perron eigenvalue `1` in sector `0`, and diagonal blocks commute with all centre twists; each is a reflection-positive centre-graded block transfer operator. Then:

1. **Identical total trace:** `Z_A(T)=Z_{B+}(T)=Z_{B-}(T)=1+nu^T+8mu^T+8eps^T` for all `T>=1`.
2. **Identical entire infinite-time measured twist table:** for every `k in S` and every integer `T>=1`,
   `r_k^A(T)=r_k^{B+}(T)=r_k^{B-}(T)=(1+nu^T)/(1+nu^T+8mu^T+8eps^T)`.
3. **Positivity and dominance:** `p_e(T)>0` for all `e`; `0<r_k(T)<1` for all seven nonzero twists `k` and all `T>=1`; and `p_0(T)>p_e(T)` for all `e!=0`, all `T>=1`, in all three operators.
4. **Different individual gaps and reversed ordering:** `A` has `E_{e,0}=-log mu` for all seven nonzero sectors. In `B_+`, the three nonzero sectors with `chi_m(e)=+1` have top `mu` (multiplicity 2) and gap `-log mu`, while the four with `chi_m(e)=-1` have top `eps` (multiplicity 1) and gap `-log eps`; `B_-` reverses the two counts. Choosing nonzero `e_+` with `chi_m(e_+)=+1` and `e_-` with `chi_m(e_-)=-1` gives `E_{e_+}^{B+}=-log mu < -log eps=E_{e_-}^{B+}` and `E_{e_+}^{B-}=-log eps > -log mu=E_{e_-}^{B-}`: strict gap ordering reverses between two operators with the same entire infinite-time measured twist table.
5. **Same identified envelope data:** for every `k in S`, `H_k` has two `chi_m=+1` and two `chi_m=-1` elements, so all three operators satisfy `sum_{e in H_k}Z_e(T)=4(mu^T+eps^T)` and `d_k(T)=8(mu^T+eps^T)/(1+nu^T+8mu^T+8eps^T)`, giving `E^(k)=-log mu` and `m^(k)=4`. Thus no function of the measured infinite table can recover the individual gaps. The ambiguity `log(mu/eps)` is arbitrarily large.

**Proof.** The sector traces are `Z_0^A=1+nu^T+mu^T+eps^T` and `Z_e^A=mu^T+eps^T`; `Z_0^{B+}=1+nu^T+2mu^T+eps^T` and `Z_e^{B+}=(1+chi_m(e))mu^T+eps^T`; `Z_0^{B-}=1+nu^T+eps^T` and `Z_e^{B-}=(1-chi_m(e))mu^T+eps^T`. Summing over all eight sectors and using `sum_{e in K}chi_m(e)=0` for `m!=0` proves (1). For `k!=0`, with `Z=1+nu^T+8mu^T+8eps^T`, character orthogonality `sum_e chi_k(e)chi_m(e)=8 delta_{k,m}` gives numerators
`N_k^A=1+nu^T`, `N_k^{B+}=1+nu^T+8 delta_{k,m}mu^T`, `N_k^{B-}=1+nu^T-8 delta_{k,m}mu^T`.
For `k in S`, `k!=m`, so all three equal `1+nu^T`, proving (2). For `k=m`, `8mu<1<1+nu^T` keeps the numerator positive, and each denominator exceeds the numerator by at least `8eps^T>0`; hence all seven twists lie in `(0,1)`. Every sector trace is positive because of `eps>0` and the atom `1` in sector `0`. Zero-flux dominance follows by direct subtraction: for `A`, `Z_0^A-Z_e^A=1+nu^T>0`; for `B_+`, differences are `1+nu^T` or `1+nu^T+2mu^T`; for `B_-`, differences are `1+nu^T` or `1+nu^T-2mu^T>1-2mu>0`. This proves (3). Gaps are immediate from the spectral top eigenvalues (4). For (5), the nontrivial character `chi_m` is balanced on the affine hyperplane `H_k` when `k!=0,m`, so each operator has two `+1` and two `-1` sectors there; summing gives the stated identities and Theorem 1 yields `(E^(k),m^(k))=(-log mu,4)` for all three. `square`

The unmeasured twist `m` separates the three operators: `r_m^A=(1+nu^T)/Z`, `r_m^{B+}=(1+nu^T+8mu^T)/Z`, `r_m^{B-}=(1+nu^T-8mu^T)/Z`. In all three operators the neutral top excited eigenvalue is `nu` (neutral gap `log 2`) and the total gap is `log 2`, so the blindness is sector-resolved and persists even with neutral and total gaps held fixed in this family.

## 4. All-seven dichotomy

**Theorem 3.** In the finite-volume reflection-positive centre-graded trace-class class: (i) the full infinite-time twist table on all seven twists determines every individual flux-sector gap `E_{e,0}` and multiplicity `m_e` (by Walsh inversion and `p_e/p_0` limits); (ii) for every proper `S`, the full infinite-time table on `S` determines the hyperplane-envelope data `(E^(k),m^(k))_{k in S}` of Theorem 1 but not individual gaps or their ordering (Theorem 2). Hence all seven twists are necessary and sufficient for individual flux-sector gap reconstruction from full-time twisted ratios. In particular, a spanning subset sufficient for single-box trace constraints is not sufficient for per-sector gap identifiability.

## 5. Reproducibility

A pure Python 3 standard-library deterministic check script (exact `fractions.Fraction`, no file reads) verifies exactly, for all 126 nonempty proper twist subsets and all `T=1,...,6`: equal total traces; identical measured twist table `(1+nu^T)/(1+nu^T+8mu^T+8eps^T)`; all seven twists in `(0,1)`; strict positivity of all sector traces; strict zero-flux dominance; hyperplane-sum identities; exact gap reversal between `B_+` and `B_-`; and negative controls. It reports `SUMMARY PASS=14 FAIL=0` and `ALL CHECKS PASSED`. The concrete example `S={2,4,6,7}`, `m=1`, `T=2` has `r_k=15625000/15635001` identically on `S` for `A,B_+,B_-`, while the unmeasured twist takes `15625000/15635001`, `15635000/15635001`, and `5205000/5211667`.

**Scope.** All theorems are finite-volume reflection-positive centre-graded trace-class algebra and explicit finite-dimensional block witnesses. They are not theorems about actual 4D SU(2) Wilson transfer matrices; all actual principal-box values, sector-resolved limits, and continuum statements remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
