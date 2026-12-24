# earlier report - Exact weak-coupling drop of the full-space D-block single-link mode in 4D SU(2) Wilson theory

## Integrator card

- **Slot / role:** earlier report, Campaign C06 (Fibre margin `alpha_D`, D-block spectrum, weighted M2), Exploitation Lead - Computation (L2).
- **Exact claims / labels:**
  1. **`PROVED` (actual 4D SU(2) Wilson finite torus): in-`H_v` single-link character.** For every legal torus `M = 2L >= 4`, `n' = 2n < M`, and action convention `d mu_beta ∝ exp(beta_W sum_p cos theta_p)`, `cos theta_p = (1/2) Re Tr U_p`, and every fixed fine link `e`, the fundamental character `f_0(U_e) = chi_{1/2}(U_e) = Tr U_e` satisfies `Q_beta f_0 = E_beta[f_0 | c] = 0` identically for all `beta_W`, hence `f_0 in H_v = ker Q` exactly. Proof: the non-block endpoint vertex `v` of `e` (a non-even coordinate vertex) has every straight length-2 coarse-link path meeting its incident star in 0 or 2 links, so the coarse algebra is invariant under the local gauge transformation at `v`; averaging `Tr(phi U_e)` over Haar `phi in SU(2)` kills `f_0`.
  2. **`PROVED` (exact small-coupling expansion, fixed single-link trial):** with `f_0 = chi_{1/2}(U_e)`, normalized `||f_0||^2 = 1`, the Rayleigh quotient of `D_block` obeys
     \[
     R_{e}(\beta_W):=\frac{\langle f_0,T_\beta f_0\rangle}{\langle f_0,f_0\rangle}
     = 1 - \frac{3}{16 n'}\,\beta_W^2 + O(\beta_W^3).
     \]
     Exact coefficient `c_2(n') = 3/(16 n') > 0`; consequently `lambda_min(D_block) < 1` for every sufficiently small `beta_W > 0` (an explicit finite `beta_0(n') > 0`). The coefficient is the exact fixed-trial `R_0` value; the optimized variational coefficient on `A'^perp` in earlier report is `3/(8n')` (factor two from the correction `g`), and we do not claim equality with the true spectral minimum.
  3. **`PROVED` (two-sided full-space window, combining earlier report ordered phase):** for every legal 4D torus, the same single-link mode also has ordered-phase eigenvalue `(1-1/n')^3 in [1/8,1) < 1` (earlier report), so full-space `lambda_min(D_block) < 1` at both sufficiently small and sufficiently large `beta_W > 0`. The interior of the coupling interval remains `OPEN`; earlier report's pending flat-limit refinement to `(1-1/n')^4` only lowers the large-`beta` minimum further and leaves this theorem intact.
  4. **`OPEN` / scope locks:** actual 4D SU(2) Wilson gauge-invariant `lambda_min(D_block^{gi})` at finite `beta_W > 0`, uniform-in-tower fibre margin `(F)`, `(W)`, M2, SDPI margin, continuum/mass-gap, and Clay remain `OPEN`. The mode is gauge-variant (full-space `L^2` fibre mode), not a gauge-invariant observable; no uniform lower bound or failure is claimed.
- **Constants:** `c_2(n') = 3/(16 n')`; n'=2 -> `3/32`, n'=4 -> `3/64`, n'=8 -> `3/128`; ordered-phase single-link value `(1-1/n')^3 >= 1/8`; visible pair count `3 n'^3`; per-pair conditional norm squared `1/16`.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}` (`checks.py`: **67 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic).
- **One-line public summary:** On finite 4D SU(2) Wilson tori the full-space single-link D-block mode lies in the fibre space and has exact weak-coupling Rayleigh quotient `1 - 3/(16n') beta_W^2 + O(beta_W^3)`, giving a small-coupling drop below 1 that matches the ordered-phase drop at large coupling.
- **Opening exploited:** earlier report ordered-phase full-space theorem (`lambda_min=(1-1/n')^3`, finite large-`beta` drop) left the `beta_W=0` threshold value `1` and its weak-coupling side open; earlier report computed `3/(8n')` for the optimized `A'^perp` compression floor in C08, not for the fixed `H_v` single-link mode or the C06 two-sided window.
- **Ledger item moved:** **C06-L5** (certified analytic small-`beta_W` D-block spectrum of a trial mode on a legal 4D SU(2) torus; exact coefficient `3/(16n')`) and **C06-L1** evidence boundary (full-space mode drops below 1 in a neighborhood of `beta_W=0`, so the full-space heuristic `D_block >= 1` fails at all sufficiently small `beta_W>0` as well as at large `beta_W`; actual-Wilson uniform tower target untouched/`OPEN`).

---

## 0. Opening -> result -> ledger status change

**Opening.** earlier report proved that in the flat/ordered limit and for all sufficiently large finite `beta_W`, the full-space `D_block` of actual 4D SU(2) Wilson theory on every legal torus has an eigenvalue below `1`, attained by single-link modes. At `beta_W=0` product Haar gives full-space `lambda_min=1`. The sign of the leading correction at the threshold `1` was not recorded in the C06 ledger. earlier report later computed, for the C08 compression floor `lambda_min^perp` on `A'^perp`, the optimized coefficient `3/(8n')`; it did not state the C06 full-space `D_block` trial result or the exact in-`H_v` membership proof for a single link on the `b=2` block map.

**Result.** We prove `chi_{1/2}(U_e) in H_v` exactly for every `beta_W`, derive the exact second-order Rayleigh quotient `R_e(beta_W) = 1 - (3/(16n')) beta_W^2 + O(beta_W^3)`, certify the combinatorial count `3n'^3` of visible (cube, plaquette) pairs for `n'=2..8`, and combine with earlier report to give an explicit two-sided full-space drop below `1`.

**Ledger status change.** C06-L5 gains a certified exact small-coupling coefficient and the actual-Wilson full-space spectrum evidence is no longer only at `beta_W=0`/large coupling: it is strictly `<1` on both ends of the positive coupling axis. C06-L1's actual-Wilson uniform tower bound remains `OPEN`; C06-L2's gauge-invariant hidden-mode target remains `OPEN`.

---

## 1. Definitions and in-`H_v` proof

Let `Lambda_M = (Z/M)^4`, `M=2L`, legal cube side `n'=2n<M`. Coarse vertices are `B = {2y: y in Lambda_L}`; coarse links are straight length-2 block paths. Let `Q_beta = E_{mu_beta}[.|c]`, `H_v = ker Q_beta`, `T_beta = n'^{-4} sum_x (I-P_x^beta)`, `D_block = P_beta T_beta P_beta|_{H_v}`.

Fix a fine link `e=(z,0)` and let `v = z+e_0` be its odd endpoint (a non-block vertex). Under the local gauge transformation `phi` supported at `v`, `U_e -> phi U_e` (up to orientation), while every straight length-2 coarse path through `v` enters and exits `v` along two incident links, so its ordered product is unchanged; paths not through `v` are unchanged. Hence the coarse algebra `C` and the Wilson action are invariant under `phi`. Therefore `E_beta[Tr(phi U_e) | c]` is independent of `phi`; averaging `phi` over Haar `SU(2)` gives `Tr((int phi dphi) U_e) = 0`. Thus `Q_beta f_0 = 0` for every `beta_W >= 0` (finite torus, including `beta_W=0`), so `f_0 in H_v`.

## 2. Exact small-beta expansion

Write `A = sum_p cos theta_p = (1/2) sum_p chi_{1/2}(U_p)`, `mu_beta ∝ e^{beta A} d mu_0`. Since `f_0 in H_v` for all `beta`:

\[
R_e(\beta)=\frac{\langle f_0,T_\beta f_0\rangle}{\langle f_0,f_0\rangle}
=1-\frac{1}{n'^4\|f_0\|_\beta^2}\sum_{x:\,e\in V_x}\|P_x^\beta f_0\|_\beta^2 .
\]

Here `||f_0||_0^2 = E_0[chi_{1/2}(U_e)^2]=1` by SU(2) character orthogonality, and `d/d beta ||f_0||_\beta^2|_0 = E_0[f_0^2 A]=0` because every plaquette term is linear in one link and `f_0^2 = chi_{1/2}^2 = chi_0 + chi_1` is even under the center `-I` (and for plaquettes not containing `e`, `E_0[chi_p]=0`). For a cube `x` containing the base of `e`, `P_x^0 f_0 = 0`; differentiating the projection gives
`g_x := d/d beta P_x^beta f_0|_0 = E_0[f_0 A | links outside V_x]`.
Then `||P_x^beta f_0||_beta^2 = beta^2 ||g_x||_0^2 + O(beta^3)`, so

\[
R_e(\beta)=1-\frac{\beta^2}{n'^4}\sum_{x:\,e\in V_x}\|g_x\|_0^2+O(\beta^3).
\]

Only unit plaquettes `p` containing `e` and whose three other links all have base points outside `V_x` contribute to `g_x` (if any other link of `p` is inside, its Haar integral kills the trace). For each such pair `(x,p)`, cyclicity gives `chi_p = Tr(W U_e)` with `W` the product of the three outside links. The SU(2) Schur orthogonality identity

\[
\int_{SU(2)} \chi_{1/2}(U)\,\chi_{1/2}(U W)\,dU=\frac12\chi_{1/2}(W)
\]

then gives `g_{x,p} = (1/2)*(1/2) chi_{1/2}(W) = (1/4) chi_{1/2}(W)`, so `||g_{x,p}||_0^2 = (1/16) E_0[|chi_{1/2}(W)|^2]=1/16`. The visible plaquettes for different transverse directions have disjoint three-link outside products and mean-zero character, so their contributions to `||g_x||^2` are orthogonal.

**Visibility count.** For `e=(0,0)` and `a in {-(n'-1),...,0}^4`, the cube `V_a` contains `e`. For each transverse direction `mu in {1,2,3}`, the two unit plaquettes containing `e` in plane `(0,mu)` are: (i) the positive one based at `0`, which contains a link based at `0` sharing the base of `e`, hence always has an inside other-link and contributes zero; (ii) the negative one based at `-e_mu`, whose other three link bases all have `mu`-coordinate `-1`; it is visible exactly when `a_mu = 0`. Therefore the number of visible plaquettes at anchor `a` equals `#{mu in {1,2,3}: a_mu=0}`, and

\[
\sum_{x:\,e\in V_x} N_x = \sum_{a} \#\{\mu: a_\mu=0\}
= 3\cdot 1\cdot (n')^3 = 3 n'^3 .
\]

Hence `sum_x ||g_x||_0^2 = (3 n'^3)/16`, and

\[
\boxed{\ c_2(n')=\frac{3}{16 n'}>0,\qquad
R_e(\beta)=1-\frac{3}{16n'}\beta_W^2+O(\beta_W^3).\ }
\]

Since `f_0 in H_v`, `lambda_min(D_block) <= R_e(beta_W) < 1` for every `0 < beta_W < beta_0(n')` (some explicit finite `beta_0>0`, by continuity/analyticity of the finite-volume partition functions).

## 3. Relation to earlier report and the ordered phase

- **earlier report** optimized over the first-order correction `g in E_1^perp` on the larger space `A'^perp` and got `c_2 = R_0 + <H,(L'_0-I)^{-1}H> = 3/(8n')`, twice our fixed-trial `R_0=3/(16n')`. Our report does not claim equality with the true `D_block` minimum; `3/(16n')` is the exact coefficient of the explicit `H_v` trial `chi_{1/2}(U_e)`.
- **earlier report** proved that in the ordered phase the single-link mode has eigenvalue `(1-1/n')^3 in [1/8,1) < 1`. earlier report has filed a pending refinement of the full flat-limit minimum to `(1-1/n')^4` from one-vertex holonomy modes; that correction only lowers the large-`beta` minimum and leaves the single-link mode and our small-`beta` argument intact.
- **Scope:** full-space `L^2(mu)` fibre mode, gauge-variant; no gauge-invariant claim. At `beta_W=0`, the gauge-invariant fibre minimum is `1+2/n'` (accepted earlier report correction); our mode is not in that sector.

## 4. Certified checks and reproducibility

`checks.py` (pure Python 3 stdlib, exact `Fraction`/integer, deterministic) -> `checks.log`: **67 PASS / 0 FAIL**.
- **A:** For `n'=2..8`, brute-force enumeration of all `n'^4` anchors containing `e` and all 6 unit plaquettes containing `e`; exact total visible pairs `3n'^3`, exact distribution by `#zero transverse coordinates`, no mismatch.
- **B:** Exact rational coefficient `c_2=3/(16n')` for `n'=2,3,4,6,8,16` from `(1/n'^4)*(3n'^3/16)`, positivity and mismatch with parity variants.
- **C:** Exact rational Taylor check of the variational identity on the two-state exponential toy `Z=2 cosh beta`: `m(beta)=beta+O(beta^3)`, `R(beta)=1-beta^2+O(beta^4)`.
- **D:** For `n'=2,4` on `M=2n'`, exact enumeration of block vertices `B={2y}` and straight length-2 coarse paths verifies every coarse path meets the star of every non-block vertex in 0 or 2 links (interior gauge invariance used for `f_0 in H_v`).
- **E:** Ordered-phase single-link values `(1-1/n')^3` in `[1/8,1)` for `n'=2,4,8,16,32`; small-`beta` coefficients for `n'=2,4,8`.
- **F:** Tamper/negative controls detecting a spurious factor 2, the optimized `3/(8n')` vs unoptimized `3/(16n')`, and a missing `cos theta = chi/2` factor.

Reproduce: `cd the working archive report && python3 checks.py > checks.log` (exit 0).

## 5. Ledger consequence and remaining OPEN targets

- **C06-L5:** moves from ordered-phase/large-`beta` evidence to an exact analytic small-`beta_W` D-block coefficient on a legal actual-Wilson 4D torus: `R_e(beta)=1-3/(16n') beta_W^2+O(beta_W^3)<1` for small `beta_W>0`, with a two-sided full-space window below `1`.
- **C06-L1:** full-space heuristic `D_block>=1 for all beta_W` is false both near `beta_W=0` and at large `beta_W`; actual-Wilson uniform tower lower bound `(F)` remains `OPEN` because this is a finite-torus full-space gauge-variant upper edge, not a uniform lower bound or tower theorem.
- **C06-L2/C06-L8:** gauge-invariant finite-`beta_W` fibre spectrum, hidden/topological modes in actual Wilson, curvature-coupled lower bound, `(W)`, M2, SDPI margin, continuum, mass gap and Clay remain `OPEN`.

**Credits (read-only inputs, no external material copied):** earlier report (ordered-phase single-link theorem and dictionary), earlier report (optimized `lambda_min^perp` coefficient `3/(8n')`, identical variational formula), earlier report (product-Haar count and first-order rigidity context), earlier report/C06 dossier, report sibling CLAIMs 103/109/114 for lane separation. Standard SU(2) Schur orthogonality used as an exact identity.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
