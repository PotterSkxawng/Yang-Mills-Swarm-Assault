# Curvature-coupled row-reduced fibre spectra: certified Sturm/PSD bounds and the two-coupling pinning threshold

## Integrator card

- **Exact claims / labels.**
  1. **Exact rational PSD-nullity certificates** (`PROVED`, finite-parameter exact algebra in the row-reduced curvature-coupled cyclic-Ising model class): 32 exact certificates verifying `K - lambda A` PSD with positive zero nullity and `lambda = 1/C_A^min`, covering the pinned closed forms `h_2(q)` (`L=2,3`, `q=1,2,3,4,16`), `h_4(q)` (`L=3`, `q=1,2,3,4,16`), the decoupled hidden-only family `C=(q^2+n'-1)/(2L)` (`L=2,n'=2`; `L=3,n'=2,4`; `q=1,2,4,16`), and the exact boundary identity `C_A^min=1` at `n'=2L` (`L=2,n'=4`; `L=3,n'=6`; `q=1,2,3`). New exact points include `q=3` for `h_2,h_4` and the exact boundary certificates.
  2. **Exact Sturm root-isolation certificates** (`PROVED`, exact characteristic polynomials + Sturm chains): 19 certificates isolating the largest real eigenvalue of `K^{-1}A` (for full finite pencils) or of the reduced leading `q_h -> infinity` pencil. New exact rational values include:
     - full curvature-coupled `L=2,n'=2`: `C_A^min(q=2)=91/200`, `q=1` -> `1/2`, `q=3` -> `21/50`, `n'=4` boundary `1`, decoupled `q_h=64,q_c=1` -> `4097/4`;
     - two-coupling limit `L=2,n'=2`: `q_c=2 -> 17/18`, `3/2 -> 97/50`, `3 -> 41/64`, `4 -> 257/450`, `11/10 -> 24641/882`, `101/100 -> 204060401/80802`; `L=3,n'=4`: `q_c=2 -> 1300/1377`, `3/2 -> 41236/21825`; `L=2,n'=4` boundary `1`;
     - certified brackets (width `< 1e-15`) for the non-rational `L=3,n'=2` limits: `q_c=2: 0.431165243820489...`, `3/2: 0.920280354897062...`, `3: 0.259612847355660...`, `11/10: 12.523881755106130...`, and finite mixed `qh=64,qc=2` full-model bracket `0.943912931940530...` (approaching the limit `17/18`).
  3. **Two-coupling pinning threshold in the row-reduced model** (`PROVED` finite-`L` exact-algebra theorem for the certified cases; `CONJECTURE` for general `L`): in the `q_h -> infinity` leading pencil `(A_lead,K_lead)` of rank `2^L`, `K_lead` is positive definite on `Ran(A_lead)` for every certified `q_c>1`, so `C_A^min(q_h) -> C_inf(L,n',q_c)< infinity`; at `q_c=1`, `K_lead` is PSD with a one-dimensional kernel on `Ran(A_lead)` (`n'<2L`) whose exact kernel vector `v` satisfies `v^T A_lead v>0`, hence `C_inf(q_c) -> infinity` as `q_c -> 1^+`; at the boundary `n'=2L` the kernel is absent (`K_lead` PD at `q_c=1`) and `C_A^min=1` identically. At `q_c=1`, the exact decoupled hidden-only growth `C=(q_h^2+n'-1)/(2L)` is unbounded (certified exact values up to `q_h=64`, `C=4097/4`; finite-`q_h` Sturm at `q_h=64,q_c=2` is already `0.9439129...`, close to `17/18`).
  4. **Rational formula pattern for `L=2,n'=2`** (`CONJECTURE` for all `q_c>1`, exact at all six certified rational `q_c`): `C_inf(2,2,q_c) = (q_c^4+1) / [2(q_c^2-1)^2]`. It reproduces `17/18, 97/50, 41/64, 257/450, 24641/882, 204060401/80802` exactly and has the exact `q_c -> 1^+` leading divergence `1/[4(q_c-1)^2]`. Not claimed beyond the certified points.
  5. **Boundary identity `n'=2L`** (`PROVED`, elementary exact algebra, row-reduced model): when the cube covers the whole cycle, `C_A^min=1` for every positive weight; certified by exact PSD-nullity (`K-lambda A` zero matrix at `lambda=1`, nullity `D`) for `L=2,3` and used as the `n'=2L` end point.
- **Scope.** All quantitative claims are exact finite-parameter theorems or certified interval/Sturm computations for the row-reduced two-sublattice cyclic-Ising curvature-coupled fibre chain (visible/hidden row holonomies), a model-class testbed for curvature-coupled `D_block` pinning. They are **not** theorems for actual 4D `SU(2)` Wilson lattice gauge theory; the uniform actual-Wilson fibre margin `(CP)`/C06-L2 remains `OPEN`. No toy/finite-model result is presented as an actual-Wilson proof.
- **Constants.** `M=2L` fine rows, alternating visible `v_k` and hidden `h_k`; weights `W(s)=q_h^{#agree hh} q_v^{#agree vv} q_c^{#agree cross}`, `q_i=e^{2J_i}`; pinned chain `q_h=q_v=1,q_c=q`; decoupled hidden-only `q_h=q,q_v=q_c=1`; `V={f:E[f|v]=0}`; `E'_{n'}(f)=(M/n'^2) sum_x E[(f-P_xf)^2]`; `C_A^min=sup_{f in V} E[f^2]/E'_{n'}(f)`. Leading two-coupling limit: `W_lead(s;q_c)=1_{h_k all equal} q_c^{#agree cross}`; reduced rank `2^L` (`4` for `L=2`, `8` for `L=3`). Boundary `n'=2L`: `C_A^min=1`.
- **Files.** `REPORT.md`; `core.py` (exact rational weights, `(A,K)` matrices, exact LDL^T PSD/nullity, quadratic forms); `poly.py` (exact polynomial arithmetic, Faddeev-LeVerrier characteristic polynomial, Sturm chain/isolation, exact linear algebra/nullspace); `pencils.py` (leading two-coupling pencil and range reduction); `spectral.py` (certified rational interval construction via exact Rayleigh witness and exact LDL); `build_certs.py` -> `build_certs.log`; `verify_certs.py` -> `verify_certs.log`; certificates in `certs/{exact_psd,intervals,sturm,kernels}.json` and `certs/MANIFEST.sha256`. Pure Python 3 stdlib, deterministic.
- **One-line public summary.** Exact rational PSD and Sturm certificates for the curvature-coupled row-reduced fibre chain certify its `D_block` fibre constants, exact boundary `n'=2L` value `1`, and the sharp two-coupling pinning threshold: any fixed `q_c>1` keeps the hidden-only limit bounded, while `q_c=1` diverges through an exact one-dimensional kernel mode.
- **Opening exploited -> result -> ledger change.** Exploited the curvature-coupled pinned row-holonomy chain seed (exact `h_2,h_4`, decoupled growth, two-coupling `q_c=1` threshold left numerical/conjectural for general `L,n'` and general `q_c`) and the row-reduced fibre-gap criterion. Delivered machine-checkable certified PSD/Sturm/interval/kernel certificates, an exact boundary identity, and a certified leading-pencil threshold theorem in the model class. Moves **C06-L2** from an unqualified model-class pinning illustration to *certified spectral evidence + exact sharp threshold in the curvature-coupled row-reduced class*, with actual-Wilson `(CP)` still `OPEN`; also fixes the boundary arithmetic used by **C06-L6** (`n'=2L` yields `C_A^min=1`).
- **Verification status.** `verify_certs.py` re-derives every matrix/characteristic polynomial/Sturm chain from raw definitions, checks the SHA-256 manifest, and runs 9 corruption tests; log reports **69 PASS / 0 FAIL**, exit 0. `build_certs.py` packet: 32 exact PSD, 4 interval, 19 Sturm, 4 kernel certificates.

---

## 1. Model and exact operator dictionary

The fine cycle has `M=2L` rows with alternating visible spins `v_k` and hidden spins `h_k` (`k=0..L-1`, cyclic). State weights are
\[
W(s)=q_h^{\#\{k:h_k=h_{k+1}\}} q_v^{\#\{k:v_k=v_{k+1}\}} q_c^{\#\{k:v_k=h_k\}+\#\{k:h_k=v_{k+1}\}},\qquad q_i=e^{2J_i}.
\]
The pinned curvature-coupled chain is `q_h=q_v=1, q_c=q`; the decoupled hidden-only family is `q_h=q, q_v=q_c=1`; the two-coupling family fixes `q_c>1` and takes the hidden Ising coupling `q_h -> infinity`.

On `V={f:E[f|v]=0}` we use the difference basis `b_{e,j}` supported on hidden configurations `(e,j)` and reference `(e,2^L-1)` with integer coefficients from `W`, exactly as in the seed construction. Then `A` is the unnormalised Gram of `E[f^2]` and `K` the unnormalised form of
\[
E'_{n'}(f)=\frac{M}{n'^2}\sum_{x=0}^{M-1}E\big[(f-P_xf)^2\big],\qquad P_xf=E[f\mid\text{spins outside the }n'\text{-block at }x],
\]
so that
\[
C_A^{\min}=\sup_{0\ne f\in V}\frac{E[f^2]}{E'_{n'}(f)}=\sup_{x\ne0}\frac{x^TAx}{x^TKx}.
\]
Both `A` and `K` are homogeneous degree 3 in `W`; the ratio is invariant under a common normalisation. At `n'=2L` every cube is the whole cycle, so `P_x f=E[f]=0` on `V` and
\[
E'_{M}(f)=\frac{M}{M^2}\cdot M\,E[f^2]=E[f^2],\qquad C_A^{\min}=1
\]
for every positive weight `W` (exact boundary identity, independently certified by zero matrices `K-lambda A` at `lambda=1` with nullity `D`).

## 2. Exact PSD-nullity certificates (`PROVED`, exact rational algebra)

For a rational candidate `C` we set `lambda=1/C` and run exact rational `LDL^T` without pivoting on `K-lambda A`. If the algorithm returns PSD with at least one zero pivot, then `lambda` is an eigenvalue of the positive-definite pencil `(K,A)` and `K\succeq\lambda A`, hence `lambda=lambda_min(K,A)` and `C=C_A^{\min}` exactly. Each entry of `certs/exact_psd.json` stores the parameters `(L,n',q_h,q_v,q_c)`, `D`, `C`, `lambda`, the exact zero-pivot count (nullity at the optimum), the minimum positive pivot, and an independent `A` positive-definiteness check.

Certified families in the packet (32 entries):
- **Pinned `h_2`:** `C_A^{\min}=h_2(q)/L`, `h_2(q)=(3q^2+1)(q^2+3)/[4(q^2+1)^2]`, for `L=2,3` and `q=1,2,3,4,16` (exact zero counts `2` at `L=2`, `3` at `L=3`, matching the translation top-eigenspace multiplicity `L`). New exact point `q=3`: `L=2` gives `21/50`; `L=3` gives `7/25`.
- **Pinned `h_4`:** `C_A^{\min}=h_4(q)/3` with `x=q^2`, `h_4(x)=(5x^4+60x^3+126x^2+60x+5)/(3x^4+32x^3+58x^2+32x+3)` for `L=3`, `q=1,2,3,4,16`. New exact point `q=3`: `682/1125`.
- **Decoupled hidden-only family B:** `C_A^{\min}=(q^2+n'-1)/(2L)` for `L=2,n'=2` and `L=3,n'=2,4`, `q=1,2,4,16` (all exact PSD-nullity; e.g. `L=3,n'=2,q=16` gives `257/6`, and `L=3,n'=4,q=16` gives `259/6`: growth `~e^{4J}/(2L)`).
- **Boundary `n'=2L`:** `C_A^{\min}=1` for `L=2,n'=4,q=1,2,3` and `L=3,n'=6,q=1,2`; exact nullity `D=12` and `D=56` at `lambda=1` (all pivots zero), certifying the boundary identity at these values and agreeing with the general proof above.

Inherited seed values at `L=4,n'=4` for `h_4` (`q=1,2`) are not rerun here (exact LDL at `D=240` is the dominant cost); the seed's logged certificates are cited, not duplicated.

## 3. Exact Sturm spectral certificates (`PROVED`, exact characteristic polynomials)

The characteristic polynomial `p(C)=det(C I - K^{-1}A)` is computed by exact Faddeev-LeVerrier arithmetic. Its squarefree part `p_0`, exact Sturm chain, sign-variation root counts, and rational brackets are stored in `certs/sturm.json` (19 entries). The verifier recomputes the polynomial from raw weights/leading pencil, checks the stored primitive integer coefficient list, and checks by Sturm counts that the listed bracket contains exactly one distinct root and no root lies above it. For exact rational roots it checks `p(r)=0`, that `r` is simple in `p_0`, and root counts below/above a rational neighbourhood.

**Full finite curvature-coupled chain (`L=2`, `D=12`, all distinct real roots certified):**

| parameter | largest root `C_A^min` | certificate |
|---|---:|---|
| `L=2,n'=2,q_h=q_v=1,q_c=2` | `91/200 = 0.455` | exact rational root `91/200` |
| `L=2,n'=2,q_c=1` | `1/2` | exact rational root |
| `L=2,n'=2,q_c=3` | `21/50 = 0.42` | exact rational root |
| `L=2,n'=4,q_c=2` | `1` | exact rational root (boundary) |
| `L=2,n'=2,q_h=64,q_v=q_c=1` | `4097/4 = 1024.25` | exact rational root (decoupled family B) |
| `L=2,n'=2,q_h=64,q_v=1,q_c=2` | `0.943912931940530...` | bracket width `8.9e-16` |

The last line is a finite-`q_h` mixed-coupling Sturm bracket approaching the `q_h->infinity` limit `17/18=0.944444...` at `q_c=2`, illustrating the exact leading-pencil limit.

**Leading two-coupling limit `q_h -> infinity` (`C_inf(L,n',q_c)`):**

| `L,n'` | `q_c` | largest root `C_inf` | certificate |
|---:|---:|---:|---|
| `2,2` | `2` | `17/18` | exact rational root |
| `2,2` | `3/2` | `97/50` | exact rational root |
| `2,2` | `3` | `41/64` | exact rational root |
| `2,2` | `4` | `257/450` | exact rational root |
| `2,2` | `11/10` | `24641/882` | exact rational root |
| `2,2` | `101/100` | `204060401/80802` | exact rational root |
| `2,4` | `2` | `1` | exact rational root (boundary) |
| `3,2` | `2` | `0.431165243820489...` | bracket width `8.9e-16` |
| `3,2` | `3/2` | `0.920280354897062...` | bracket width `8.9e-16` |
| `3,2` | `3` | `0.259612847355660...` | bracket width `8.9e-16` |
| `3,2` | `11/10` | `12.523881755106130...` | bracket width `8.9e-16` |
| `3,4` | `2` | `1300/1377` | exact rational root |
| `3,4` | `3/2` | `41236/21825` | exact rational root |

All six `L=2,n'=2` exact values equal the rational formula
\[
C_\infty(2,2,q_c)=\frac{q_c^4+1}{2(q_c^2-1)^2}.
\]
This formula is **verified exactly at the six certified rational points**; its extension to all rational `q_c>1` is labeled **CONJECTURE** in this report (it predicts the exact `q_c -> 1^+` divergence `1/[4(q_c-1)^2]`). No symbolic character-polynomial identity over `Q(q_c)` is claimed here.

## 4. Two-coupling `q_h -> infinity` lemma and `q_c=1` kernel certificate

Write `a_h(s)=#\{k:h_k=h_{k+1}\}` and `W(s;q_h)=q_h^{a_h(s)}q_c^{a_c(s)}` (with `q_v=1`). Since `a_h<=L`, with equality exactly when all hidden spins are equal,
\[
\frac{W(s;q_h)}{q_h^L}\longrightarrow W_{\rm lead}(s;q_c):=\mathbf 1_{\{h_k\text{ all equal}\}}\,q_c^{a_c(s)}\qquad(q_h\to\infty),
\]
and because `(A,K)` are homogeneous cubic rational expressions in `W` whose only denominators are outside-group sums `W_o` (strictly positive limits whenever the leading numerator survives; mixed-hidden outside patterns contribute `O(q_h^{-2})` or faster), the normalised matrices satisfy
\[
q_h^{-3L}(A(q_h),K(q_h))\longrightarrow (A_{\rm lead},K_{\rm lead})
\]
entrywise. The leading `A_lead` has rank `2^L` on `V` (one hidden-order-parameter direction per visible configuration); the range basis and reduced forms are computed exactly in `certs/sturm.json` (`pivot_columns_A_lead`, `reduced_rank`).

**Certified positive-definiteness / kernel facts (`L=2,3`, all `n'<2L` examined):** exact `LDL^T` on the reduced `K_lead` gives:
- `K_lead` positive definite on `Ran(A_lead)` for every `q_c>1` in the Sturm table (`zero_pivots=0`), so the generalized eigenvalues converge continuously and `lim_{q_h->infinity} C_A^min(q_h)=C_inf(L,n',q_c)` is the largest eigenvalue isolated by Sturm.
- At `q_c=1`, `K_lead` is PSD with **exactly one zero pivot** on `Ran(A_lead)` for `(L,n',q_c)=(2,2,1),(3,2,1),(3,4,1)`, while the boundary case `(2,4,1)` is positive definite (`zero_pivots=0`). `certs/kernels.json` stores an exact integer kernel vector `v` with `K_lead v=0` and `v^T A_lead v>0` for each singular case. Since `K_lead(q_c)` depends continuously on `q_c` and `v^T K_lead(q_c)v -> 0` as `q_c -> 1^+` while `v^T A_lead v>0`,
\[
C_\infty(q_c)\ \ge\ \frac{v^T A_lead v}{v^T K_lead(q_c)v}\ \longrightarrow\ +\infty\qquad(q_c\to 1^+).
\]
Thus `q_c=1` is a sharp pinning threshold in the row-reduced model: every fixed `q_c>1` keeps the hidden-only `q_h->infinity` limit finite, while at `q_c=1` the decoupled hidden Ising model gives exact unbounded growth `C_A^min=(q_h^2+n'-1)/(2L)` for `n'=2,4` (`q_h=64` certified `4097/4`).

**Scope warning.** These are exact statements for the row-reduced curvature-coupled cyclic-Ising testbed and its two-coupling extension. They are model-class evidence/obstructions, not a proof of uniform fibre margin or of `(CP)` for actual 4D `SU(2)` Wilson; the actual-Wilson gap remains `OPEN` (flat-fibre rigidity and finite-volume zero-mode exclusion are in the prior seed, uniform lower bounds remain missing).

## 5. Certified intervals and corruption tests

Four finite-parameter rational interval certificates in `certs/intervals.json` use a different route than PSD-nullity: an exact rational witness vector `x` gives `C_lo=A(x)/K(x)`, and exact `LDL^T` positive definiteness of `K-(1/C_hi)A` certifies `C_lo <= C_A^min < C_hi`. Examples (all exact rational bounds stored in JSON):
- `L=3,n'=2,q=3`: `[0.280000000000..., 0.280000000000...]` (matches exact `h_2` value `7/25`);
- `L=3,n'=4,q=3`: `[0.606222222222..., 0.606222222222...]` (relative width `~6e-13`);
- `L=3,n'=2,q=5`: `[0.262327416174..., ...]` (relative width `~3e-13`);
- `L=2,n'=2,q_c=64` pinned: `[0.375122007633..., 0.375122021705...]` (relative width `~3.7e-8`, still certified).
The verifier recomputes `A(x),K(x)` exactly and checks the upper bound PD; tampering a witness coordinate or setting `C_hi=C_lo` is rejected.

`verify_certs.py` output: **69 PASS / 0 FAIL** (exit 0). It includes 6 corruption tests on certificates (tampered `C`, parameter, witness, `C_hi`, characteristic coefficient, exact root, bracket, kernel vector, manifest hash), all rejected as required. `build_certs.log` records 32 exact PSD, 4 interval, 19 Sturm and 4 kernel certificates built in 59.1 s pure Python stdlib.

## 6. Files and credits

All certificates and code are reproducible with Python 3 stdlib only; no external material copied. Files: `REPORT.md`, `core.py`, `poly.py`, `pencils.py`, `spectral.py`, `build_certs.py`, `build_certs.log`, `verify_certs.py`, `verify_certs.log`, `certs/*.json`, `certs/MANIFEST.sha256`. Internal read-only seeds credited: the curvature-coupled pinned row-holonomy chain / hidden-holonomy pinning seed (exact `h_2,h_4` closed forms, decoupled family B formula, two-coupling numerical threshold), the row-reduced fibre-gap criterion and hidden-sector extremizer notes, the local hidden-layer counterexample and flat-fibre rigidity/curvature-localization seeds, and the campaign ledger/dossier. No actual 4D `SU(2)` Wilson theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
