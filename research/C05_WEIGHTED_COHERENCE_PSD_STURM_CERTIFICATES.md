# earlier report - Certified PSD, spectral, Sturm and interval certificates for weighted coherence (C05-L2)

## Integrator card

- **Slot / role:** earlier report, Campaign C05 Computation/Certification 2 (E2). **Workdir:** `the working archive report/`.
- **Exact claims / labels:**
  1. **`PROVED` (exact rational certificate, product-Gaussian testbed):** For every listed state Gram matrix (single edge, collinear pair, aligned pair, 2-/3-/4-edge vertex stars, 8-edge two-shell star at `n'=4`), the full cross-`A` Gram `K` is PSD with certified exact inertia `(n+,0,n0)`; exact rational characteristic polynomials are square-free factored, their roots are all real, isolated in disjoint rational intervals with exact multiplicities, and the interval multiplicities match inertia. Examples: 4-star `K` inertia `(5,0,0)`, eigenvalues certified in `[20685/524288,41961/1048576]`, `[4095/16384,513/2048]^(x3)`, `[70329/262144,281907/1048576]`; 8-star `K=(1/4)I_8`, root `1/4` multiplicity 8. Block-diagonal-only matrices are also PSD, but the aligned-pair full Gram has inertia `(3,0,3)` versus `(4,0,2)` for the diagonal-only matrix, so the two operators differ.
  2. **`ERRATUM` / `COUNTEREXAMPLE` to earlier report weighted tables (product-Gaussian testbed):** earlier report `certify.py` accumulates only `sum_A(p_A sum_sigma c^2-p_A^2 N_A^2)`, omitting cross-`A` Gram terms. Its 4-star values `1048591/16399` (`R_coh`) and `1048591/1572608` (`W`) are the diagonal-only values and are refuted; full-Gram certified values are `1044495/16399` and `1044495/1572608` at `n'=4` (and `3976709/18437`, `3976709/5308224` at `n'=6`; `67076111/131087`, `67076111/83885056` at `n'=8`). The earlier report star8 table (`R_coh=n'^3`, `L=2/(n'+8)`, `W=2n'/(n'+8)`) survives because star8 cut sets are pairwise disjoint (`N=Ndiag`).
  3. **`PROVED` (repaired sharp weighted constant, product-Gaussian testbed):** The earlier report upper bound `W<=2n'/(n'+3)<2` does not require the erroneous diagonal-only numerator. Using only the full-Gram inherited `R_coh<=n'^3` (i.e. `N<=n'^3 D`), `D<=C/4` (since `p_A<=1/2`), `T0>=N_I+C/2`, and incidence `C(n'-1)<=8N_I`, one gets `W=N/(n'^2 T0)<=2n'/(n'+3)<2`. Combined with the star8 lower bound `W=2n'/(n'+8)->2`, this proves **`K_W^*=sup W=2`** in the product-Gaussian testbed (not attained at finite `n'`). earlier report's `L<=2/(n'-1)`, `2<=K_W<=12/5` is valid but weaker and superseded; its discriminant print `-11616` is an arithmetic typo (exact discriminant `-1184`).
  4. **`PROVED` (exact Sturm/seam certificate):** `T_full-16R_w=72n'^2-200n'+143` has no real roots (Sturm count 0), leading coefficient positive, and exact minimum `37/9>0`, so `16R_w<T_full` for all real `n'`. The 16-offset seam matrix diagonalizes exactly by the Walsh basis with eigenvalues `lambda_0=(2n'-1)^4-16(n'-2)^4`, `lambda_j=(-1)^j(2n'-1)^{4-j}` (multiplicity `C(4,j)`); inertia is `(8,8,0)` (symmetric indefinite, not PSD), determinant `lambda_0(2n'-1)^28`, Sturm distinct sign counts `(3 positive, 2 negative)`.
  5. **`PROVED` / `COUNTEREXAMPLE` (dense-RP common-mode model, non-Wilson class):** Fine covariance `C=I_{2N}+N^{-1}J_{2N}` has exact inverse `I_{2N}-(3N)^{-1}J_{2N}`, inertia `(2N,0,0)` for `N=4,8,16`, spectrum `3` on the all-ones common mode and `1` on the orthogonal complement (verified by an invertible eigenbasis; `N=4` characteristic polynomial and Sturm intervals certify multiplicities 1 and 7). The dense-RP derivation identity gives `R_coh=3M(N-V)/(3N-V)`, `720/47` at `N=16,V=1,M=16`, and `R/n'^3>n'/2` on the 4D scaling sequence `n'=8,16,32`. This is a counterexample to common-mode elimination from positivity/RP/bounded covariance alone, not a Wilson counterexample.
  6. **`OPEN` (actual Wilson):** actual 4D SU(2) Wilson weighted coherence `(W)`, common-mode elimination `(CM)`, seam orthogonality/summability `(SO)`, and weighted M2 transport remain `OPEN`. No actual-Wilson theorem or counterexample is claimed here.
- **Scope:** 4D straight-path `b=2` product-Gaussian block-average testbed, finite coarse supports, Hermite multi-indices `m_e>=1`, legal no-wrap torus cube side `n'` even; plus the explicitly non-Wilson dense-RP Gaussian family and exact seam arithmetic. No gauge/Wilson/Clay claim.
- **Constants:** `K_W^*=2`; upper `W<=2n'/(n'+3)`; star8 `W=2n'/(n'+8)`, `L=2/(n'+8)`; full 4-star `R_coh=1044495/16399`, `W=1044495/1572608` at `n'=4`; seam `T_full=64n'^3-216n'^2+248n'-97`, `R_w=4n'^3-18n'^2+28n'-15`, gap minimum `37/9`; dense-RP `720/47`, limit ratio `45/47`; certificate `TOTAL PASS=401 FAIL=0`, corruption tests `7/7 detected`.
- **Files:** `CLAIM.md`, `certify.py`, `certify.log`, `REPORT.md` (all in `the working archive report/`).
- **One-line public summary:** Exact rational PSD/inertia, Sturm root-isolation and interval certificates on weighted-coherence Gram, seam and dense-RP common-mode matrices repair the sharp product-Gaussian weighted constant `K_W^*=2` proof, expose the diagonal-only 4-star erratum and a seam-gap discriminant typo, and certify the seam spectrum and common-mode obstruction.
- **Opening exploited:** earlier report E2 weighted/seam/common-mode certificate (diagonal-only numerator, claimed `K_W=2`, seam spectrum, dense-RP arithmetic); earlier report full cross-`A` weighted identity and `L<=2/(n'-1)`; earlier report corrected full-Gram 4-star and star8 laws; earlier report/084 live conflict on `K_W=2` versus `12/5`.
- **Ledger item moved:** **C05-L2** - sharp product-Gaussian weighted constant certified as `K_W^*=2` by a repaired full-Gram proof chain; earlier report diagonal-only 4-star weighted tables issued as erratum; earlier report discriminant typo and weaker `12/5` bracket reconciled; seam and dense-RP common-mode spectral/PSD certificates delivered; actual-Wilson `(W)/(CM)/(SO)` remain `OPEN`.

---

## 1. Exact identities and what was certified

For a finite path support `S` and Hermite monomial `He_alpha` with `p_e=2^{-m_e}<=1/2`, `p_A=prod_{e in A} p_e`, cube anchors are grouped into `N_I` inside anchors (some edge fully inside) and cut states `(A,sigma)` with counts `c_{A,sigma}=N(A,sigma)` and `N_A=sum_sigma c_{A,sigma}`, `C=sum_A N_A`. The exact full cross-`A` Gram is

\[
K_{(A,\sigma),(B,\tau)}/\alpha! = p_{A\cup B}\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B,
\]

and

\[
N/\alpha!=\sum_{s,t}N_sN_t K_{s,t},\quad
D/\alpha!=\sum_A p_A(1-p_A)N_A,\quad
T_0=N_I+\sum_A(1-p_A)N_A,
\]

with `R_coh=N/D`, `L=D/T0`, `W=N/(n'^2 T0)`. The diagonal-only quantity used by earlier report is

\[
N_{\rm diag}/\alpha!=\sum_A\Big(p_A\sum_\sigma c_{A,\sigma}^2-p_A^2N_A^2\Big),
\]

which equals `N` only when distinct cut sets never overlap in a state pair (e.g. star8). The state Gram matrices `K` and block-diagonal `K_bd` are computed directly from the state list of the exact cube-anchor engine.

## 2. Certified PSD, inertia, characteristic-polynomial and Sturm intervals (Section B)

For each support the certificate (`certify.py` Section B) builds `K`, checks `N=c^T K c` and `Ndiag=c^T K_bd c` against the direct engine, computes exact congruence inertia of symmetric rational matrices by 1x1/2x2 pivoted elimination, computes the characteristic polynomial by Faddeev-LeVerrier and cross-checks `det(xI-K)=p(x)` at `x=-1,0,1,2`, square-free factors `p`, counts real root signs by Sturm sequences, isolates every distinct root in a rational interval of width `<=1/1024`, and matches interval multiplicities to inertia.

Sample certified table at `n'=4`:

| support | `K` inertia | `K_bd` inertia | certified `K` eigenvalues (interval, multiplicity) |
|---|---|---|---|
| single edge | `(1,0,1)` | `(1,0,1)` | `0^(x1)`, `[4095/8192,1025/2048]^(x1)` |
| collinear pair | `(2,0,0)` | `(2,0,0)` | `[4095/16384,513/2048]^(x2)` |
| aligned pair | `(3,0,3)` | `(4,0,2)` | `0^(x3)`, three positive intervals (log) |
| 2-star | `(3,0,0)` | `(3,0,0)` | three positive intervals (log) |
| 3-star | `(4,0,0)` | `(4,0,0)` | four positive intervals (log) |
| 4-star | `(5,0,0)` | `(5,0,0)` | `[20685/524288,41961/1048576]`, `[4095/16384,513/2048]^(x3)`, `[70329/262144,281907/1048576]` |
| 8-star | `(8,0,0)` | `(8,0,0)` | `[4095/16384,513/2048]^(x8)` = `(1/4)^8` |

The aligned-pair inertia difference `(3,0,3)` versus `(4,0,2)` is a direct spectral proof that replacing the full Gram by its block-diagonal part changes the quadratic form (and can change PSD rank).

## 3. Diagonal-only erratum and repaired sharp weighted constant (Section C)

**Erratum to earlier report.** The earlier report `certify.py` function `analyze` sets `N_coh += tA` per cut set `A` and never sums the `A != B` cross terms of `K`; consequently its 4-star assertions are the refuted diagonal-only values. Direct full-Gram evaluation gives:

| `n'` | full `R_coh` | full `W` | diagonal-only `W` |
|---:|---:|---:|---:|
| 4 | `1044495/16399` | `1044495/1572608` | `1048591/1572608` |
| 6 | `3976709/18437` | `3976709/5308224` | `3981317/5308224` |
| 8 | `67076111/131087` | `67076111/83885056` | `67108879/83885056` |

**Repaired sharp-constant chain (`PROVED`, product-Gaussian testbed).** Let `S` be any finite support, `m_e>=1`, legal even `n'`, and let `N` be the full-Gram numerator. Since `p_A<=1/2`:

\[
D=\sum_A p_A(1-p_A)N_A\le \sum_A \tfrac14 N_A=\tfrac14 C,\qquad
T_0=N_I+\sum_A(1-p_A)N_A\ge N_I+\tfrac12 C.
\]

The inherited product-Gaussian coherence theorem gives `R_coh=N/D<=n'^3`, hence `N<=n'^3 D<=n'^3 C/4`. The incidence lemma (choose a cut edge per cut anchor and shift inward `n'-1` steps; each inside anchor receives at most one charge per signed axis direction, 8 total) gives `C(n'-1)<=8N_I`, so `N_I>=C(n'-1)/8` and

\[
T_0\ge \frac{C(n'-1)}8+\frac C2=\frac{C(n'+3)}8,\qquad
W=\frac{N}{n'^2T_0}\le \frac{n'^3C/4}{n'^2\cdot C(n'+3)/8}=\frac{2n'}{n'+3}<2.
\]

The star8 support has `N=Ndiag=2n'^6`, `D=2n'^3`, `T0=n'^3(n'+8)`, hence `W=2n'/(n'+8)->2`; therefore `K_W^*=2`. The certificate checks the chain inequalities exactly on every structured support and on all 156 size-`<=2` subsets drawn from a 12-edge local pool (78 subsets at `n'=2` and 78 at `n'=4`), plus structured 1-/2-/3-/4-/8-edge supports up to `n'=10` and mixed degrees `m_e in {1,2}`, with `PASS` on all. The analytic polynomial checks include `2-2n'/(n'+3)=6/(n'+3)>0`, `2n'/(n'+8)<2n'/(n'+3)`, exact width expression `10n'/((n'+3)(n'+8))`, and the rational/decimal bracket at `n'=10^6`: `99999/50000 < 2n'/(n'+8) < 2n'/(n'+3) < 1999995/1000000 < 2`.

**Reconciliation with earlier report.** earlier report's charging bound `L<=2/(n'-1)` implies `K_W<=2n'/(n'-1)<=12/5` for `n'>=6`, which is valid but weaker than the repaired `L<=2/(n'+3)` here (the latter follows from `D<=C/4` plus incidence). earlier report's discriminant `-11616` is a typo: the exact discriminant of `72n'^2-200n'+143` is `40000-41184=-1184`, and the exact minimum is `143-40000/288=37/9>0`.

## 4. Seam matrix spectral/Sturm certificate (Section D)

Polynomials are certified for `n'=2..12` and the exact gap `T_full-16R_w=72n'^2-200n'+143` is certified positive on all real `n'` by Sturm (no real roots) plus leading coefficient positive and exact vertex minimum `37/9>0`. For `n'=4,6,8,10`, the 16x16 XOR-radial seam matrix `M_{w,v}=M_{|w xor v|}` satisfies exact Walsh eigenvector equations and the inverse Walsh reconstruction identity `(1/16) sum_S chi_S(w) lambda_{|S|} chi_S(v)=M_{w,v}`. Its exact determinant is `lambda_0(2n'-1)^28`; exact inertia from rational congruence is `(8,8,0)` at every tested `n'`, so the seam matrix is symmetric indefinite (not PSD); Sturm sign counts on the distinct-eigenvalue polynomial give 3 positive and 2 negative eigenvalues.

## 5. Dense reflection-positive common-mode certificate (Section E)

For the dense-RP Gaussian family, the fine covariance `C=I_{2N}+N^{-1}J_{2N}` is certified for `N=4,8,16`: exact inverse `C^{-1}=I_{2N}-(3N)^{-1}J_{2N}` with `C C^{-1}=I`, exact PSD inertia `(2N,0,0)`, all-ones eigenvector eigenvalue `3`, difference-basis vectors eigenvalue `1`, and invertible eigenbasis (determinant nonzero). For `N=4`, the exact characteristic polynomial equals `(x-3)(x-1)^7` and Sturm root isolation returns intervals around `1` multiplicity 7 and `3` multiplicity 1. The exact arithmetic derivation identity is verified for `N in {4,5,6,8,16,1296}` and several `V,M`, giving `R_coh=3M(N-V)/(3N-V)`, `720/47` at `N=16,V=1,M=16`, and `R/n'^3>n'/2` at `n'=8,16,32` (certified log values `160.661157`, `153.560382`, `199.627636`), with limit ratio `45/47`. This certifies the non-Wilson common-mode obstruction only; actual Wilson `(CM)` remains `OPEN`.

## 6. Certificate run and corruption tests (Section F)

Run from `the working archive report/`:

```
python3 certify.py > certify.log
```

Result: **`TOTAL PASS=401 FAIL=0`**, **`CORRUPTION TESTS DETECTED=7/7`**, `ALL earlier report CERTIFICATE CHECKS PASSED` (deterministic, pure Python 3 stdlib, exact Fractions, no file reads). Corruption tests tamper: full 4-star numerator to the old diagonal-only value; upper bound swapped to lower bound; Gram diagonal sign flipped (PSD check rejects); seam `lambda_1` sign; dense-RP coefficient `3->2`; incidence constant `8->1`; and star8 `L(n'=10)=1/9` to `1/10`; all are rejected.

## 7. Actual Wilson verdict and credits

- Actual 4D SU(2) Wilson all-`g` weighted coherence `(W)`, common-mode elimination `(CM)`, seam orthogonality/summability `(SO)`, uniform fibre margin and M2 transport remain `OPEN`; every positive statement above is product-Gaussian testbed arithmetic/algebra or dense-RP model-class arithmetic. No toy-to-Wilson upgrade; no mass-gap/Clay claim.
- Internal read-only inputs: earlier report, earlier report, earlier report E2, earlier report/157/161/168/222/413/503-506, earlier report/084/086 claims and reports as available; pure stdlib code written here, no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
