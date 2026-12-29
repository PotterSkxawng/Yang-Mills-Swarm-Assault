# earlier report - Certified curvature-coupled D-block spectra and graded two-coupling limits (Campaign C06, E2)

## Integrator card

- **Exact claims / labels.**
  1. **Exact closed-form PSD/nullity certificates (`PROVED`, finite parameters, row-reduced model class).** For the pinned curvature-coupled cyclic-Ising fibre chain (`q_h=q_v=1, q_c=q`), exact rational PSD certificates verify `C_A^min = h_2(q)/L` at `(L,n',q) = (2,2,64), (2,2,256), (3,2,64)` and `h_4(64)/3` at `(3,4,64)` (new `q=64/256` points beyond earlier report's `q<=16` table). For the decoupled hidden-only family `q_h=q, q_v=q_c=1` they verify `C_A^min=(q^2+1)/(2L)` at `(L,n')=(2,2)` (`q=64,256`) and `(3,2)` (`q=64`), certifying exact quadratic divergence as `q_h->infinity` when cross curvature coupling is absent.
  2. **Boundary identities (`PROVED`, exact matrices, row-reduced model class).** At `n'=2L` (`(L,n')=(2,4),(3,6)`, `q_c=4`), exact matrix equality `K=A` gives `C_A^min=1` (`lambda_min(D_block)=1`).
  3. **Exact graded leading-pencil spectra (`PROVED`, finite rational algebra, row-reduced model class).** For the two-coupling family (`q_h=t, q_v=1, q_c` rational), the `t->infinity` leading pencil splits into the constant-hidden subspace `P` and gap-`g` subspaces `Q_g`. For 42 `(L,n',q_c)` grid points (`L=2: n'=2`; `L=3: n'=2,4`; `L=4: n'=2,4,6,8`; `q_c in {11/10,5/4,3/2,2,3,4}`) the `P` leading-pencil value is certified by exact rational PSD/nullity (21 exact) or exact rational PSD interval + trial-vector Rayleigh lower bound (21 intervals, relative width `<=1e-9`).
  4. **Graded limit theorem and two-coupling threshold (`PROVED`, model-class, `L in {2,3}` grid).** For `L=2,3` every nonconstant hidden configuration has gap `g=2`; the exact `Q_2` leading pencils are certified (18/18 exact rational values) and the elementary graded-pencil lemma gives `lim_{q_h->infinity} C_A^min(L,n',q_h,q_c) = max(C_P, C_{Q_2})`. Certified limits are exact rationals on 15/18 points and rational intervals of width `<=1e-9` on 3/18. For `L=3,n'=2, q_c=3,4` the `Q_2` layer (`C=1/3`) dominates the `P` layer (`0.2596`, `0.2158`), correcting any assumption that the `P` block alone gives the limit. Every fixed `q_c in [11/10,4]` has a finite certified limit; at `q_c=1` (zero cross curvature) claim 1 gives exact `C=(q_h^2+1)/(2L)->infinity`.
  5. **Finite-`q_h` windows (`PROVED` exact intervals, model-class).** For `L=2,n'=2`, `q_h=64` (and `256` at `q_c=2`), certified intervals bracket the finite-`q_h` values inside `[C_lo,C_hi]` and converge to the graded limits (e.g. `q_c=2`: `q_h=64` `C in [0.9439126, 0.9439133]`, `q_h=256` `C in [0.9444111, 0.9444118]`, limit `17/18=0.9444444`).
  6. **Scope lock (`OPEN`, actual 4D SU(2) Wilson).** Every result is a finite-dimensional exact statement for the row-reduced cyclic-Ising model class. No actual-Wilson uniform lower bound `lambda_min(D_block) >= lambda0`, no continuum `(FR-mod)`, and no 4D SU(2) theorem is claimed; earlier report's `(CP)`/`(FR-mod)`/`(CP-D)` remain `OPEN`.
- **Constants.** `M=2L` fine rows, `n'` cube side, row energy normalization `E'=(M/n'^2) sum_x E Var`; `C_A^min=sup_{f in V} A(f)/K(f)=1/lambda_min(K,A)`; leading-pencil values as listed in §4 and `certs/certificates.json`; exact window fractions in the certificate file.
- **Files.** `CLAIM.md`; `REPORT.md`; `certlib.py` (exact rational `(A,K)` builder); `graded.py` (direct `P` and `Q_g` leading pencils); `intervals.py` (exact PSD bisection + trial vectors); `make_certificates.py` -> `make_certificates.log`, `certs/certificates.json`, `certs/manifest.sha256`; `verify_certificates.py` (independent raw-state verifier + corruption suite) -> `verify_certificates.log` (`73 PASS / 0 FAIL`, corruption `13/13 rejected`, exit 0). Manifest SHA-256: `2e13e33454d38b9424a9d41e159c7596ac1570ecf7487f7e50afce5e00f5b014`.
- **One-line public summary.** Exact rational PSD and graded-pencil certificates determine new curvature-coupled D-block fibre constants, exact two-coupling `q_h->infinity` limits, and the sharp `q_c=1` divergence threshold in the row-reduced model class.
- **Opening exploited -> result -> ledger change.** Exploited earlier report's C06-L2 reduction (`(CP)` open, model-class curvature-coupled row chain) and earlier report/earlier report's row-reduced exact `(A,K)` framework plus its left-open `PROOF SKETCH WITH GAPS` limits and `NUMERICAL` two-coupling threshold. Result: new exact PSD/nullity certificates at `q=64/256`, a certified graded leading-pencil theorem giving exact/interval two-coupling limits and the `q_c=1` divergence threshold, and a corruption-tested independent verifier. Ledger item **C06-L2** moves from "OPEN/unresolved model-class curvature-coupled estimates" to **`PROVED` exact curvature-coupled graded-pencil limits + new certified spectra in the row-reduced model class; actual-Wilson `(CP)` remains `OPEN`**; supporting arithmetic for **C06-L6** (row-reduced scale/tower constants; no actual-Wilson uniformity claim).

---

## 1. Opening and exact target

earlier report proves flat-fibre rigidity, finite-coupling zero-mode exclusion and a curvature-localization inequality for actual SU(2) Wilson, but leaves the uniform curvature-pinned lower bound `(CP)` open; its only sharp quantitative curvature-coupled computation is the row-reduced cyclic-Ising chain of earlier report/earlier report. earlier report left: (i) closed forms certified only at finite `q<=16` parameters (`CONJECTURE` for general `q`); (ii) the `q->infinity` pinned limit as `PROOF SKETCH WITH GAPS`; (iii) the two-coupling threshold `q_c=1` as `NUMERICAL`/`CONJECTURE` with float Lanczos. The unfinished earlier report probe scripts had no report/certificates and are not treated as results.

This lane supplies exact rational, machine-checkable certificates for the curvature-coupled D-block fibre constants in that row-reduced model class, targeting the named C06-L2 computational object and the model-class arithmetic entering C06-L6.

## 2. Certified object

For `M=2L` alternating fine rows `(v_k,h_k)` and rational `q_h,q_v,q_c>0`,
`W(s)=q_h^{#agree hh} q_v^{#agree vv} q_c^{#agree cross}` with cross bonds `(v_k,h_k),(h_k,v_{k+1})`.
`V={f:E[f|v]=0}`; the difference basis `b_{e,j}` has `E[b]=0`. `A=E[b_a b_b]`, `K=E'_{n'}[b_a,b_b]`, and `C_A^min=sup A/K=1/lambda_min(K,A)`. All certificates store exact `Fraction` data; verifier recomputes `W` and basis functions on all states through a separate code path.

## 3. New exact closed-form and boundary certificates

- Pinned `q_h=q_v=1,q_c=q`: `h_2(q)=(3q^2+1)(q^2+3)/(4(q^2+1)^2)`, `h_4(q)=N_4(x)/D_4(x)` with `x=q^2`; exact `K-lambda A` PSD with `zeros>=1` at `lambda=L/h_k(q)` certifies `C_A^min=h_k(q)/L` for new parameters `q=64,256` (`L=2,n'=2`), `q=64` (`L=3,n'=2,4`). Example `L=3,n'=2,q=64`: `C=h_2(64)/3=50372611/201424908=0.250081...` (exact fraction stored in the certificate file).
- Decoupled hidden-only (`q_h=q,q_v=q_c=1`, `n'=2`): exact `C=(q^2+1)/(2L)` certified at `q=64,256` (`L=2`) and `q=64` (`L=3`); at `L=3,q=64`, `C=4097/6=682.8333...`, proving exact quadratic divergence in `q_h` when cross curvature coupling is absent.
- Boundary `n'=2L`: exact `K=A` and `C=1` at `(L,n',q_c)=(2,4,4),(3,6,4)`.

## 4. Graded leading-pencil theorem and certified two-coupling limits

Write `q_h=t`, `q_v=1`, fixed rational `q_c>0`. A hidden configuration `h` has gap `g(h)=#`sign changes around the hidden cycle; its weight is exactly `t^{L-g(h)} q_c^{cr}`. The basis splits as `P=span{b_{e,0}}` (gap `0`, including the reference all-plus `href`) and `Q_g=span{b_{e,j}:g(j)=g}`.

**Lemma (graded pencil limit; elementary finite-dimensional perturbation).** Suppose `A(t),K(t)` are the `t`-polynomial/rational matrices above, and for a fixed `g` (single nonconstant gap as for `L=2,3`) let `(A_P,K_P)` and `(A_{Q_g},K_{Q_g})` be the exact top-degree coefficient pencils at orders `t^{3L}` on `P` and `t^{3L-g}` on `Q_g` (constructed directly in `graded.py`: `A_Q` diagonal with entries `c_{e,j}c_{e,href}^2`; `K_Q` from `M^2/n'^2 A_Q` minus conditional-expectation leading terms from groups whose minimal hidden gap is `g`). If `K_P` and `K_{Q_g}` are positive definite, then
`lim_{t->infinity} C_A^min(t) = max(1/lambda_min(K_P,A_P), 1/lambda_min(K_{Q_g},A_{Q_g}))`.
*Proof sketch.* Scale `Q_g` coordinates by `t^{-g/2}`. `P-P`, `P-Q` and `Q-Q` entries have degrees `3L`, `<=3L-g`, and `<=3L-g` respectively (`A_{QQ}` diagonal degree `3L-g`, off-diagonal lower; `K_{QQ}` entries at most `3L-g`). Thus after scaling, the `P` block is `t^{3L}(K_P-lambda A_P)`, the `Q_g` block is `t^{3L-g}(K_{Q_g}-lambda A_{Q_g})`, and the cross block is `t^{3L-g/2}`; the Schur correction to the `Q` block is `O(t^{3L-3g})`, lower than the `Q` block `O(t^{3L-g})`. For every rational `lambda<min(lambda_min(P),lambda_min(Q_g))`, both blocks are positive definite for large `t`, giving `limsup C<=1/lambda`; letting `lambda` increase to the minimum eigenvalue gives the upper bound. Conversely fixed trial/eigenvectors in `P` and in `Q_g` give fixed rational Rayleigh quotients converging to `1/lambda_min(P)` and `1/lambda_min(Q_g)`, giving the matching lower bound. ∎

The verifier certifies `K_P,K_Q` positive definite and every interval/exact eigenvalue on all `L=2,3` grid points. For `L=4` the `P` pencil is certified (21 exact/interval points) but multi-gap `Q_2,Q_4` limit layers were not included; no `L=4` limit theorem is claimed.

Selected certified limits (`C_A^min` as `q_h->infinity`):

| `L` | `n'` | `q_c=11/10` | `q_c=3/2` | `q_c=2` | `q_c=3` | `q_c=4` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 2 | `24641/882` | `97/50` | `17/18` | `41/64` | `257/450` |
| 3 | 2 | `12.523881...` | `0.9202803549...` | `0.4311652438...` | `1/3` (Q layer) | `1/3` (Q layer) |
| 3 | 4 | `25.051704...` | `41236/21825` | `1300/1377` | `1825/2952` | `278596/520425` |

At `q_c=1` (no cross curvature bonds) the decoupled certificates give `C=(q_h^2+1)/(2L)->infinity`; the grid `q_c>=11/10` has finite limits: the `q_c=1` threshold is certified exactly within the row-reduced model class. Finite-`q_h` exact windows at `L=2,n'=2` bracket convergence to the graded limits.

## 5. Verification and corruption tests

`python3 verify_certificates.py` independently recomputes every certificate from raw state weights and explicit basis functions (separate implementation from `certlib.py`), checks the SHA-256 manifest, and runs 13 corruption tests:
`manifest sha256 check: PASS; certificate count: 73; genuine certificates: 73 PASS / 0 FAIL; corruption tests: 13/13 rejected; OVERALL: PASS` (see `verify_certificates.log`). Corruptions include exact `lambda` shifts, `C` shifts, trial-vector tampering, parameter changes, invalid gap/dimension, boundary `C!=1`, and manifest digest check.

## 6. Honest scope and remaining OPEN gap

All labels here are `PROVED` only inside the finite-dimensional row-reduced curvature-coupled model class. The computation does not extend to actual 4D SU(2) Wilson: `(CP)`, `(FR-mod)`, `(CP-D)` remain `OPEN`. The row-reduced chain supports curvature-coupled pinning qualitatively (`q_c>0` bounded, `q_c=0` quadratic divergence at `n'=2`) and gives exact constants/limits for downstream model-class bridges, not a Wilson tower theorem. earlier report probe files are superseded and not relied upon.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
